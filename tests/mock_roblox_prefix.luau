-- Test-only minimal Roblox and Rayfield doubles; background tasks are not run.
local controls = {}
local labels = {}
local function warn(...) end
local os = table.clone(os)
local mockClock = 1000
os.clock = function() return mockClock end
local nativeTypeof = typeof
local function typeof(value)
    if type(value) == "table" and value.__type then return value.__type end
    return nativeTypeof(value)
end
local vectorMeta = {}
local function vector(x, y, z)
    local value = {__type = "Vector3", X = x, Y = y, Z = z, Magnitude = math.sqrt(x*x + y*y + z*z)}
    return setmetatable(value, vectorMeta)
end
vectorMeta.__unm = function(a) return vector(-a.X, -a.Y, -a.Z) end
vectorMeta.__sub = function(a, b) return vector(a.X - b.X, a.Y - b.Y, a.Z - b.Z) end
vectorMeta.__add = function(a, b) return vector(a.X + b.X, a.Y + b.Y, a.Z + b.Z) end
vectorMeta.__mul = function(a, n) return vector(a.X * n, a.Y * n, a.Z * n) end
vectorMeta.__index = function(v, key)
    if key == "Dot" then return function(a, b) return a.X*b.X + a.Y*b.Y + a.Z*b.Z end end
    if key == "Unit" then return vector(v.X / v.Magnitude, v.Y / v.Magnitude, v.Z / v.Magnitude) end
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
local clonedParts = {}
local function node(name, className)
    local self = {Name = name, ClassName = className, children = {}, ChildAdded = event(), ChildRemoved = event(), DescendantAdded = event(), Changed = event(), Parent = nil, Archivable = true, Transparency = 0}
    if className == "IntValue" or className == "NumberValue" then self.Value = 0 end
    function self:Add(child)
        child.Parent = self
        table.insert(self.children, child)
        self.ChildAdded:Fire(child)
        return child
    end
    function self:GetChildren() return self.children end
    function self:FindFirstChildOfClass(class)
        for _, child in ipairs(self.children) do
            if child:IsA(class) then return child end
        end
        return nil
    end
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
            or (class == "GuiButton" and (self.ClassName == "TextButton" or self.ClassName == "ImageButton"))
            or (class == "ValueBase" and (self.ClassName == "IntValue" or self.ClassName == "NumberValue" or self.ClassName == "StringValue" or self.ClassName == "BoolValue" or self.ClassName == "Color3Value"))
    end
    function self:IsDescendantOf(ancestor)
        local parent = self.Parent
        while parent do
            if parent == ancestor then return true end
            parent = parent.Parent
        end
        return false
    end
    function self:GetAttribute(name) return self.attributes and self.attributes[name] end
    function self:SetAttribute(name, value)
        self.attributes = self.attributes or {}
        self.attributes[name] = value
    end
    function self:Clone()
        local clone = node(self.Name, self.ClassName)
        table.insert(clonedParts, clone)
        return clone
    end
    function self:ClearAllChildren() self.children = {} end
    function self:Destroy() self.destroyed = true end
    return self
end
local storage = node("ReplicatedStorage", "ReplicatedStorage")
local workspace = node("Workspace", "Workspace")
local players = node("Players", "Players")
local player = node("Tester", "Player")
player.CharacterAdded = event()
players.LocalPlayer = player
players.members = {player}
function players:GetPlayers() return self.members end
function players:GetPlayerFromCharacter(character)
    if player.Character == character then return player end
    return nil
end
local npcs = workspace:Add(node("NPCs", "Folder"))
local merchant = npcs:Add(node("Merchant", "Model"))
local part = merchant:Add(node("HumanoidRootPart", "Part"))
local prompt = part:Add(node("DialogClick", "ProximityPrompt"))
local runService = {Heartbeat = event(), RenderStepped = event()}
local collectionService = {mobs = {}}
function collectionService:GetTagged(tag)
    if tag == "Mob" then return self.mobs end
    return {}
end
local lighting = node("Lighting", "Lighting")
local tweens = {}
function tweens:Create(object, info, properties)
    return {
        Play = function()
            object.tweened = true
            for key, value in pairs(properties) do object[key] = value end
        end,
        Cancel = function() end,
    }
end
workspace.CurrentCamera = node("Camera", "Camera")
local services = {Players = players, Workspace = workspace, ReplicatedStorage = storage, RunService = runService, Lighting = lighting, TweenService = tweens, CollectionService = collectionService}
local game = {}
function game:GetService(name) return services[name] end
function game:HttpGet() return "" end
local createdInstances = {}
local Instance = {new = function(class)
    local object = node(class, class)
    table.insert(createdInstances, object)
    return object
end}
local function color(r, g, b) return {__type = "Color3", R = r, G = g, B = b} end
local Color3 = {fromRGB = function(r, g, b) return color(r/255, g/255, b/255) end, new = color}
local Vector3 = {new = vector}
local cfMeta = {__mul = function(a, b) return setmetatable({left = a, right = b}, getmetatable(a)) end}
cfMeta.__index = {ToObjectSpace = function(self, other) return setmetatable({source = self, target = other}, cfMeta) end}
local CFrame = {
    new = function(x, y, z) return setmetatable({x = x, y = y, z = z}, cfMeta) end,
    Angles = function(x, y, z) return setmetatable({x = x, y = y, z = z}, cfMeta) end,
}
local TweenInfo = {new = function(duration) return {duration = duration} end}
local Enum = {HumanoidDisplayDistanceType = {None = "None"}, AnimationPriority = {Action = "Action"}, Material = {Neon = "Neon"}, HumanoidStateType = {Freefall = "Freefall", Running = "Running"}, HumanoidRigType = {R6 = "R6", R15 = "R15"}, UserInputState = {Begin = "Begin", End = "End"}}
local task = {threads = {}, delayed = {}}
function task.delay(seconds, fn) table.insert(task.delayed, fn) end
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
            labels[text] = label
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
local function require(module)
    if module.mockModule then return module.mockModule end
    error("mock module unavailable")
end
local firedPrompt = nil
local function fireproximityprompt(value) firedPrompt = value end
