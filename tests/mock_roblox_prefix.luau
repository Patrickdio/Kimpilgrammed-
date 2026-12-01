-- Test-only minimal Roblox and Rayfield doubles; background tasks are not run.
local controls = {}
local nativeTypeof = typeof
local function typeof(value)
    if type(value) == "table" and value.__type then return value.__type end
    return nativeTypeof(value)
end
local function vector(x, y, z)
    return {__type = "Vector3", X = x, Y = y, Z = z}
end
local function event()
    local result = {listeners = {}}
    function result:Connect(fn)
        local connection = {fn = fn, connected = true}
        function connection:Disconnect() self.connected = false end
        table.insert(self.listeners, connection)
        return connection
    end
    function result:Fire(...)
        for _, connection in ipairs(self.listeners) do
            if connection.connected then connection.fn(...) end
        end
    end
    return result
end
local function node(name, className)
    local self = {Name = name, ClassName = className, children = {}, ChildAdded = event(), Parent = nil}
    function self:Add(child)
        child.Parent = self
        table.insert(self.children, child)
        self.ChildAdded:Fire(child)
        return child
    end
    function self:GetChildren() return self.children end
    function self:FindFirstChild(name)
        for _, child in ipairs(self.children) do
            if child.Name == name then return child end
        end
        return nil
    end
    function self:GetDescendants()
        local result = {}
        local function visit(parent)
            for _, child in ipairs(parent.children) do
                table.insert(result, child)
                visit(child)
            end
        end
        visit(self)
        return result
    end
    function self:IsA(class)
        return self.ClassName == class or (class == "BasePart" and self.ClassName == "Part")
    end
    function self:IsDescendantOf(ancestor)
        local parent = self.Parent
        while parent do
            if parent == ancestor then return true end
            parent = parent.Parent
        end
        return false
    end
    function self:GetAttribute() return nil end
    function self:Destroy() self.destroyed = true end
    return self
end
local storage = node("ReplicatedStorage", "ReplicatedStorage")
local workspace = node("Workspace", "Workspace")
local players = node("Players", "Players")
local player = node("Tester", "Player")
players.LocalPlayer = player
function players:GetPlayers() return {player} end
local npcs = workspace:Add(node("NPCs", "Folder"))
local merchant = npcs:Add(node("Merchant", "Model"))
local part = merchant:Add(node("HumanoidRootPart", "Part"))
local prompt = part:Add(node("DialogClick", "ProximityPrompt"))
local services = {Players = players, Workspace = workspace, ReplicatedStorage = storage}
local game = {}
function game:GetService(name) return services[name] end
function game:HttpGet() return "" end
local task = {threads = {}}
function task.spawn(fn)
    local thread = coroutine.create(fn)
    table.insert(task.threads, thread)
    return thread
end
function task.wait(seconds) return coroutine.yield(seconds) end
function task.step(thread)
    local ok, result = coroutine.resume(thread)
    assert(ok, result)
    return result
end
local RayfieldMock = {notifications = {}}
function RayfieldMock:Notify(notification) table.insert(self.notifications, notification) end
function RayfieldMock:CreateWindow()
    local window = {}
    function window:CreateTab()
        local tab = {}
        function tab:CreateSection() end
        function tab:CreateLabel(text)
            local label = {text = text}
            function label:Set(value) self.text = value end
            return label
        end
        local function control(config)
            local item = {config = config}
            function item:Refresh(options, reset) self.options = options end
            controls[config.Name] = item
            return item
        end
        function tab:CreateDropdown(config) return control(config) end
        function tab:CreateInput(config) return control(config) end
        function tab:CreateToggle(config) return control(config) end
        function tab:CreateButton(config) return control(config) end
        return tab
    end
    return window
end
local function loadstring() return function() return RayfieldMock end end
local firedPrompt = nil
local function fireproximityprompt(value) firedPrompt = value end
