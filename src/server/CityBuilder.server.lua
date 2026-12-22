--[[
    Superpower Ragdoll City - Procedural City Block
    Builds a grounded modern American downtown with multi-storey buildings,
    readable architecture, furnished interiors, streets and ambient NPCs.
    All geometry is generated from ordinary Roblox Parts; no unverified asset IDs.
]]

local Players = game:GetService("Players")
local PathfindingService = game:GetService("PathfindingService")
local CollectionService = game:GetService("CollectionService")
local Workspace = game:GetService("Workspace")

local ROOT_NAME = "GeneratedCity"
local NPC_FOLDER_NAME = "NPCs"

local old = Workspace:FindFirstChild(ROOT_NAME)
if old then old:Destroy() end

local city = Instance.new("Folder")
city.Name = ROOT_NAME
city.Parent = Workspace

local function folder(parent, name)
    local f = Instance.new("Folder")
    f.Name = name
    f.Parent = parent
    return f
end

local function part(parent, name, size, cf, color, material, opts)
    local p = Instance.new("Part")
    p.Name = name
    p.Size = size
    p.CFrame = cf
    p.Color = color
    p.Material = material or Enum.Material.Concrete
    p.Anchored = true
    p.TopSurface = Enum.SurfaceType.Smooth
    p.BottomSurface = Enum.SurfaceType.Smooth
    if opts then
        if opts.Transparency then p.Transparency = opts.Transparency end
        if opts.Reflectance then p.Reflectance = opts.Reflectance end
        if opts.Shape then p.Shape = opts.Shape end
        if opts.CanCollide ~= nil then p.CanCollide = opts.CanCollide end
        if opts.CastShadow ~= nil then p.CastShadow = opts.CastShadow end
    end
    p.Parent = parent
    return p
end

local function block(parent, name, size, x, y, z, color, material, opts)
    return part(parent, name, size, CFrame.new(x, y, z), color, material, opts)
end

local function addWindow(parent, cf, width, height, tint)
    local glass = part(parent, "WindowGlass", Vector3.new(width, height, 0.22), cf,
        tint or Color3.fromRGB(91, 125, 145), Enum.Material.Glass,
        {Transparency = 0.28, Reflectance = 0.08, CanCollide = false})
    local trim = Color3.fromRGB(218, 218, 210)
    local frameDepth = 0.32
    part(parent, "WindowFrame", Vector3.new(0.13, height + 0.18, frameDepth),
        cf * CFrame.new(-width/2, 0, 0), trim, Enum.Material.Metal)
    part(parent, "WindowFrame", Vector3.new(0.13, height + 0.18, frameDepth),
        cf * CFrame.new(width/2, 0, 0), trim, Enum.Material.Metal)
    part(parent, "WindowSill", Vector3.new(width + 0.22, 0.14, frameDepth),
        cf * CFrame.new(0, -height/2, 0), trim, Enum.Material.Metal)
    part(parent, "WindowHeader", Vector3.new(width + 0.22, 0.14, frameDepth),
        cf * CFrame.new(0, height/2, 0), trim, Enum.Material.Metal)
    part(parent, "WindowMullion", Vector3.new(0.09, height, 0.26),
        cf, trim, Enum.Material.Metal)
    return glass
end

local function addSign(parent, text, cf, size, color)
    local board = part(parent, "StorefrontSign", size, cf, color, Enum.Material.SmoothPlastic)
    local gui = Instance.new("SurfaceGui")
    gui.Name = "SignFace"
    gui.Face = Enum.NormalId.Front
    gui.SizingMode = Enum.SurfaceGuiSizingMode.PixelsPerStud
    gui.PixelsPerStud = 45
    gui.Parent = board
    local label = Instance.new("TextLabel")
    label.BackgroundTransparency = 1
    label.Size = UDim2.fromScale(1, 1)
    label.Text = text
    label.TextColor3 = Color3.fromRGB(248, 246, 236)
    label.TextScaled = true
    label.Font = Enum.Font.GothamBold
    label.Parent = gui
    return board
end

local function makeBench(parent, x, y, z, rotation)
    local cf = CFrame.new(x, y, z) * CFrame.Angles(0, rotation or 0, 0)
    local wood = Color3.fromRGB(119, 83, 55)
    local metal = Color3.fromRGB(52, 58, 62)
    part(parent, "BenchSeat", Vector3.new(7, 0.35, 1.5), cf * CFrame.new(0, 2, 0), wood, Enum.Material.Wood)
    part(parent, "BenchBack", Vector3.new(7, 1.8, 0.3), cf * CFrame.new(0, 3, -0.62), wood, Enum.Material.Wood)
    for _, dx in ipairs({-2.8, 2.8}) do
        part(parent, "BenchLeg", Vector3.new(0.35, 2, 1.1), cf * CFrame.new(dx, 1, 0), metal, Enum.Material.Metal)
    end
end

local function makeTree(parent, x, z, scale)
    scale = scale or 1
    local trunkHeight = 8 * scale
    block(parent, "TreeTrunk", Vector3.new(1.2, trunkHeight, 1.2), x, trunkHeight/2, z,
        Color3.fromRGB(102, 75, 51), Enum.Material.Wood)
    local crown = part(parent, "TreeCanopy", Vector3.new(8, 8, 8) * scale,
        CFrame.new(x, trunkHeight + 3.4*scale, z), Color3.fromRGB(66, 112, 67),
        Enum.Material.Grass, {Shape = Enum.PartType.Ball, CanCollide = false})
    crown.Name = "LeafCanopy"
end

local function makeStreetLight(parent, x, z)
    local metal = Color3.fromRGB(48, 53, 57)
    block(parent, "StreetLightPole", Vector3.new(0.45, 16, 0.45), x, 8, z, metal, Enum.Material.Metal)
    block(parent, "StreetLightArm", Vector3.new(4, 0.35, 0.35), x + 1.7, 15.7, z, metal, Enum.Material.Metal)
    local lamp = block(parent, "StreetLamp", Vector3.new(2.2, 0.45, 1.5), x + 3.1, 15.4, z,
        Color3.fromRGB(232, 225, 193), Enum.Material.Glass, {CanCollide = false})
    local light = Instance.new("PointLight")
    light.Color = Color3.fromRGB(255, 239, 205)
    light.Brightness = 0.8
    light.Range = 22
    light.Enabled = false
    light.Parent = lamp
end

local function makeOfficeDesk(parent, x, y, z, facing)
    local cf = CFrame.new(x, y, z) * CFrame.Angles(0, facing or 0, 0)
    local top = Color3.fromRGB(139, 112, 84)
    local dark = Color3.fromRGB(62, 66, 69)
    part(parent, "DeskTop", Vector3.new(7, 0.35, 3.2), cf * CFrame.new(0, 3, 0), top, Enum.Material.Wood)
    for _, dx in ipairs({-2.8, 2.8}) do
        part(parent, "DeskLeg", Vector3.new(0.25, 3, 2.6), cf * CFrame.new(dx, 1.5, 0), dark, Enum.Material.Metal)
    end
    part(parent, "Monitor", Vector3.new(2.2, 1.55, 0.22), cf * CFrame.new(0, 4, -0.85),
        Color3.fromRGB(35, 42, 47), Enum.Material.SmoothPlastic)
    part(parent, "MonitorScreen", Vector3.new(1.95, 1.25, 0.04), cf * CFrame.new(0, 4, -0.98),
        Color3.fromRGB(113, 145, 158), Enum.Material.Glass, {CanCollide = false})
    part(parent, "Keyboard", Vector3.new(2.1, 0.12, 0.75), cf * CFrame.new(0, 3.25, 0.75),
        Color3.fromRGB(38, 41, 43), Enum.Material.SmoothPlastic)
    part(parent, "OfficeChairSeat", Vector3.new(2.2, 0.35, 2.2), cf * CFrame.new(0, 1.8, 3.1),
        Color3.fromRGB(48, 59, 68), Enum.Material.Fabric)
    part(parent, "OfficeChairBack", Vector3.new(2.2, 2, 0.35), cf * CFrame.new(0, 2.8, 4),
        Color3.fromRGB(48, 59, 68), Enum.Material.Fabric)
    part(parent, "ChairStem", Vector3.new(0.35, 1.5, 0.35), cf * CFrame.new(0, 0.85, 3.1),
        dark, Enum.Material.Metal)
end

local function makeApartmentSet(parent, x, y, z)
    local wall = Color3.fromRGB(226, 221, 207)
    local wood = Color3.fromRGB(137, 99, 68)
    part(parent, "ApartmentBedBase", Vector3.new(6, 1.1, 8), CFrame.new(x, y + 0.7, z),
        wood, Enum.Material.Wood)
    part(parent, "Mattress", Vector3.new(5.8, 0.55, 7.8), CFrame.new(x, y + 1.5, z),
        Color3.fromRGB(238, 236, 225), Enum.Material.Fabric)
    part(parent, "Pillow", Vector3.new(2.3, 0.35, 1.5), CFrame.new(x, y + 1.95, z - 2.7),
        wall, Enum.Material.Fabric)
    part(parent, "Nightstand", Vector3.new(2, 2, 2), CFrame.new(x + 4.3, y + 1, z - 2),
        wood, Enum.Material.Wood)
    part(parent, "Sofa", Vector3.new(7, 2, 3), CFrame.new(x - 8, y + 1, z + 5),
        Color3.fromRGB(89, 111, 103), Enum.Material.Fabric)
    part(parent, "CoffeeTable", Vector3.new(5, 0.5, 2.5), CFrame.new(x - 8, y + 1.3, z + 1),
        wood, Enum.Material.Wood)
end

local function makeElevator(parent, x, y, z, floorCount)
    local steel = Color3.fromRGB(126, 132, 136)
    local dark = Color3.fromRGB(54, 59, 63)
    part(parent, "ElevatorShaftBack", Vector3.new(8, floorCount*13, 0.6),
        CFrame.new(x, y + floorCount*6.5, z - 4), dark, Enum.Material.Metal)
    part(parent, "ElevatorCabin", Vector3.new(7.2, 10, 7),
        CFrame.new(x, y + 5, z), steel, Enum.Material.Metal)
    part(parent, "ElevatorDoorLeft", Vector3.new(3.3, 8, 0.18),
        CFrame.new(x - 1.7, y + 5, z + 3.6), Color3.fromRGB(171, 176, 177), Enum.Material.Metal)
    part(parent, "ElevatorDoorRight", Vector3.new(3.3, 8, 0.18),
        CFrame.new(x + 1.7, y + 5, z + 3.6), Color3.fromRGB(171, 176, 177), Enum.Material.Metal)
    part(parent, "ElevatorPanel", Vector3.new(0.5, 2, 0.18),
        CFrame.new(x + 4.3, y + 4, z + 3.5), Color3.fromRGB(44, 48, 50), Enum.Material.Metal)
end

local function makeStairFlight(parent, x, y, z, width, count, rise, run)
    for i = 0, count - 1 do
        local stepY = y + i*rise + rise/2
        local stepZ = z + i*run
        part(parent, "StairTread", Vector3.new(width, rise, run + 0.15),
            CFrame.new(x, stepY, stepZ), Color3.fromRGB(153, 153, 146), Enum.Material.Concrete)
    end
    local railColor = Color3.fromRGB(67, 72, 75)
    part(parent, "StairHandrail", Vector3.new(0.18, count*rise + 1, count*run + 1),
        CFrame.new(x + width/2 - 0.2, y + count*rise/2 + 0.5, z + count*run/2),
        railColor, Enum.Material.Metal)
end

local function makeBuilding(parent, spec)
    local model = Instance.new("Model")
    model.Name = spec.name
    model.Parent = parent
    local x, z, floors = spec.x, spec.z, spec.floors
    local width, depth = spec.width or 54, spec.depth or 48
    local floorHeight = 13
    local totalHeight = floors*floorHeight
    local palette = spec.palette
    local baseY = 0

    part(model, "Foundation", Vector3.new(width + 2, 2, depth + 2),
        CFrame.new(x, 1, z), Color3.fromRGB(91, 91, 86), Enum.Material.Concrete)
    -- Hollow structural shell: floor slabs and perimeter walls leave usable interior space.
    for floor = 0, floors do
        part(model, "ConcreteFloorSlab", Vector3.new(width, 0.8, depth),
            CFrame.new(x, 2 + floor*floorHeight, z), palette.roof, Enum.Material.Concrete)
    end
    part(model, "RearExteriorWall", Vector3.new(width, totalHeight, 1),
        CFrame.new(x, totalHeight/2 + 2, z - depth/2), palette.wall, Enum.Material.Concrete)
    part(model, "LeftExteriorWall", Vector3.new(1, totalHeight, depth),
        CFrame.new(x - width/2, totalHeight/2 + 2, z), palette.wall, Enum.Material.Concrete)
    part(model, "RightExteriorWall", Vector3.new(1, totalHeight, depth),
        CFrame.new(x + width/2, totalHeight/2 + 2, z), palette.wall, Enum.Material.Concrete)
    -- Front is deliberately open around the glazing and entrance so the lobby is reachable.
    for _, dx in ipairs({-width/2 + 0.5, width/2 - 0.5}) do
        part(model, "FrontFacadePier", Vector3.new(1, totalHeight, 1),
            CFrame.new(x + dx, totalHeight/2 + 2, z + depth/2), palette.trim, Enum.Material.Concrete)
    end
    part(model, "GroundFloorFacadeHeader", Vector3.new(width, 1.2, 1),
        CFrame.new(x, 13, z + depth/2), palette.trim, Enum.Material.Concrete)

    -- Ground-floor storefront/lobby glazing and a proper entrance canopy.
    for i = -2, 2 do
        local wx = x + i*(width/5)
        addWindow(model, CFrame.new(wx, 7.1, z + depth/2 + 0.34), width/6.4, 7.5,
            Color3.fromRGB(105, 139, 151))
    end
    part(model, "MainEntrance", Vector3.new(6, 9, 0.35),
        CFrame.new(x, 6.8, z + depth/2 + 0.65), Color3.fromRGB(45, 56, 62),
        Enum.Material.Glass, {Transparency = 0.2})
    part(model, "EntranceCanopy", Vector3.new(18, 0.7, 6),
        CFrame.new(x, 13, z + depth/2 + 3), palette.trim, Enum.Material.Metal)
    for _, dx in ipairs({-8, 8}) do
        part(model, "CanopySupport", Vector3.new(0.45, 5.5, 0.45),
            CFrame.new(x + dx, 10, z + depth/2 + 4.8), palette.trim, Enum.Material.Metal)
    end
    addSign(model, spec.sign, CFrame.new(x, 15.4, z + depth/2 + 0.45),
        Vector3.new(math.min(width - 8, 34), 2.6, 0.5), palette.sign)

    -- Repeated upper floors with framed windows, spandrels and corner piers.
    for floor = 1, floors - 1 do
        local y = 2 + floor*floorHeight + floorHeight/2
        part(model, "FloorBand", Vector3.new(width + 0.8, 0.45, depth + 0.8),
            CFrame.new(x, 2 + floor*floorHeight, z), palette.trim, Enum.Material.Concrete)
        for side = 1, 4 do
            local count = side <= 2 and 5 or 4
            for index = 1, count do
                local offset = (index - (count + 1)/2) * ((side <= 2 and width or depth)/(count + 0.35))
                local cf
                if side == 1 then
                    cf = CFrame.new(x + offset, y, z + depth/2 + 0.34)
                elseif side == 2 then
                    cf = CFrame.new(x + offset, y, z - depth/2 - 0.34) * CFrame.Angles(0, math.pi, 0)
                elseif side == 3 then
                    cf = CFrame.new(x + width/2 + 0.34, y, z + offset) * CFrame.Angles(0, math.pi/2, 0)
                else
                    cf = CFrame.new(x - width/2 - 0.34, y, z + offset) * CFrame.Angles(0, -math.pi/2, 0)
                end
                addWindow(model, cf, side <= 2 and 5.8 or 5.2, 7.2, palette.glass)
            end
        end
    end

    -- Roof parapet, access hut and mechanical equipment.
    part(model, "Roof", Vector3.new(width + 1, 1, depth + 1),
        CFrame.new(x, totalHeight + 2.5, z), palette.roof, Enum.Material.Concrete)
    for _, edge in ipairs({
        {Vector3.new(width, 2, 0.7), CFrame.new(x, totalHeight + 3.8, z + depth/2)},
        {Vector3.new(width, 2, 0.7), CFrame.new(x, totalHeight + 3.8, z - depth/2)},
        {Vector3.new(0.7, 2, depth), CFrame.new(x + width/2, totalHeight + 3.8, z)},
        {Vector3.new(0.7, 2, depth), CFrame.new(x - width/2, totalHeight + 3.8, z)},
    }) do
        part(model, "RoofParapet", edge[1], edge[2], palette.trim, Enum.Material.Concrete)
    end
    part(model, "RooftopAccessRoom", Vector3.new(12, 7, 10),
        CFrame.new(x - width/4, totalHeight + 6.5, z - depth/4), palette.wall, Enum.Material.Concrete)
    for i = 1, 3 do
        part(model, "HVACUnit", Vector3.new(6, 3, 5),
            CFrame.new(x + width/4 + i*3, totalHeight + 4.5, z - depth/4),
            Color3.fromRGB(117, 122, 124), Enum.Material.Metal)
    end

    -- Furnished ground lobby and a sample of furnished upper-floor space.
    local interior = folder(model, "InteriorFurnishings")
    part(interior, "LobbyReceptionDesk", Vector3.new(12, 3.5, 3),
        CFrame.new(x - 10, 3.8, z + 8), palette.wood, Enum.Material.Wood)
    part(interior, "LobbySofa", Vector3.new(10, 2, 3),
        CFrame.new(x + 12, 2.8, z + 10), palette.fabric, Enum.Material.Fabric)
    part(interior, "LobbyCoffeeTable", Vector3.new(5, 0.5, 3),
        CFrame.new(x + 12, 1.8, z + 5), palette.wood, Enum.Material.Wood)
    part(interior, "LobbyPlantPot", Vector3.new(2, 2, 2),
        CFrame.new(x + width/2 - 6, 2, z + depth/2 - 7), Color3.fromRGB(91, 72, 55), Enum.Material.Ceramic)
    part(interior, "LobbyPlantLeaves", Vector3.new(4, 5, 4),
        CFrame.new(x + width/2 - 6, 5.3, z + depth/2 - 7), Color3.fromRGB(61, 112, 67),
        Enum.Material.Grass, {Shape = Enum.PartType.Ball, CanCollide = false})

    if spec.kind == "Office" then
        for i = 0, 3 do
            makeOfficeDesk(interior, x - 12 + (i%2)*24, 2, z - 12 + math.floor(i/2)*16, 0)
        end
        part(interior, "MeetingTable", Vector3.new(14, 0.6, 6),
            CFrame.new(x + 10, 3.1, z - 16), palette.wood, Enum.Material.Wood)
        for i = 1, 6 do
            part(interior, "MeetingChair", Vector3.new(1.8, 2.5, 1.8),
                CFrame.new(x + 3 + (i%3)*6, 2.1, z - 11 + math.floor(i/3)*-10),
                palette.fabric, Enum.Material.Fabric)
        end
    elseif spec.kind == "Residential" or spec.kind == "Hotel" then
        makeApartmentSet(interior, x + 8, 1.5, z - 12)
        if spec.kind == "Hotel" then
            part(interior, "HotelBedsideLamp", Vector3.new(0.6, 2, 0.6),
                CFrame.new(x + 12, 3.3, z - 14), Color3.fromRGB(225, 206, 157), Enum.Material.SmoothPlastic)
        end
    else
        part(interior, "RetailCounter", Vector3.new(14, 3.5, 3),
            CFrame.new(x + 8, 3.8, z - 12), palette.wood, Enum.Material.Wood)
        for i = 1, 4 do
            part(interior, "RetailShelf", Vector3.new(2, 6, 10),
                CFrame.new(x - 15 + i*7, 4, z - 15), palette.trim, Enum.Material.Wood)
        end
    end

    makeElevator(interior, x - width/2 + 8, 2, z - depth/2 + 8, floors)
    makeStairFlight(interior, x + width/2 - 8, 2, z - depth/2 + 5, 6, 12, 1, 1.1)

    -- Clearly marked building identity.
    model:SetAttribute("BuildingType", spec.kind)
    model:SetAttribute("FloorCount", floors)
    model:SetAttribute("HasFurnishedInterior", true)
    model:SetAttribute("HasElevator", true)
    return model
end

local palettes = {
    office = {
        wall = Color3.fromRGB(177, 181, 179), trim = Color3.fromRGB(224, 224, 215),
        roof = Color3.fromRGB(103, 108, 108), glass = Color3.fromRGB(89, 125, 148),
        sign = Color3.fromRGB(55, 76, 91), wood = Color3.fromRGB(126, 95, 68),
        fabric = Color3.fromRGB(66, 82, 92),
    },
    apartment = {
        wall = Color3.fromRGB(197, 184, 161), trim = Color3.fromRGB(237, 226, 204),
        roof = Color3.fromRGB(113, 103, 91), glass = Color3.fromRGB(101, 133, 145),
        sign = Color3.fromRGB(92, 78, 65), wood = Color3.fromRGB(139, 101, 68),
        fabric = Color3.fromRGB(96, 111, 99),
    },
    hotel = {
        wall = Color3.fromRGB(191, 183, 168), trim = Color3.fromRGB(231, 224, 211),
        roof = Color3.fromRGB(102, 99, 94), glass = Color3.fromRGB(91, 128, 145),
        sign = Color3.fromRGB(91, 57, 45), wood = Color3.fromRGB(128, 92, 65),
        fabric = Color3.fromRGB(105, 73, 65),
    },
    retail = {
        wall = Color3.fromRGB(187, 190, 184), trim = Color3.fromRGB(226, 224, 211),
        roof = Color3.fromRGB(112, 111, 102), glass = Color3.fromRGB(103, 139, 151),
        sign = Color3.fromRGB(52, 91, 75), wood = Color3.fromRGB(132, 98, 67),
        fabric = Color3.fromRGB(77, 96, 82),
    },
}

-- Streets, lane markings and sidewalks.
local roads = folder(city, "RoadNetwork")
block(roads, "MainRoad", Vector3.new(520, 1, 76), 0, -0.6, 0,
    Color3.fromRGB(48, 51, 54), Enum.Material.Asphalt)
block(roads, "CrossRoad", Vector3.new(76, 1, 520), 0, -0.55, 0,
    Color3.fromRGB(48, 51, 54), Enum.Material.Asphalt)
for x = -240, 240, 24 do
    block(roads, "LaneDash", Vector3.new(12, 0.08, 0.55), x, -0.02, 0,
        Color3.fromRGB(231, 222, 187), Enum.Material.SmoothPlastic)
end
for z = -240, 240, 24 do
    block(roads, "LaneDash", Vector3.new(0.55, 0.08, 12), 0, 0.02, z,
        Color3.fromRGB(231, 222, 187), Enum.Material.SmoothPlastic)
end
for _, side in ipairs({-1, 1}) do
    block(roads, "NorthSouthSidewalk", Vector3.new(520, 1.2, 12), 0, 0, side*47,
        Color3.fromRGB(177, 175, 165), Enum.Material.Concrete)
    block(roads, "EastWestSidewalk", Vector3.new(12, 1.2, 520), side*47, 0, 0,
        Color3.fromRGB(177, 175, 165), Enum.Material.Concrete)
end

-- A pedestrian plaza and central landscaped pocket.
local plaza = folder(city, "CivicPlaza")
block(plaza, "PlazaPaving", Vector3.new(150, 1, 125), 0, 0, 105,
    Color3.fromRGB(190, 187, 176), Enum.Material.Concrete)
block(plaza, "FountainBasin", Vector3.new(30, 2, 30), 0, 1.2, 105,
    Color3.fromRGB(125, 139, 142), Enum.Material.Concrete)
local water = block(plaza, "FountainWater", Vector3.new(25, 0.3, 25), 0, 2.4, 105,
    Color3.fromRGB(91, 153, 174), Enum.Material.Glass, {Transparency = 0.3, CanCollide = false})
block(plaza, "FountainColumn", Vector3.new(4, 6, 4), 0, 5, 105,
    Color3.fromRGB(180, 179, 169), Enum.Material.Marble)
for _, pos in ipairs({{-55,65},{55,65},{-55,145},{55,145}}) do
    makeTree(plaza, pos[1], pos[2], 1.15)
end
makeBench(plaza, -35, 0, 92, math.pi/2)
makeBench(plaza, 35, 0, 92, -math.pi/2)
makeBench(plaza, -35, 0, 128, math.pi/2)
makeBench(plaza, 35, 0, 128, -math.pi/2)

local buildings = folder(city, "Buildings")
makeBuilding(buildings, {name="Civic Financial Center", sign="CIVIC FINANCIAL", kind="Office",
    x=-115, z=-112, floors=8, width=62, depth=52, palette=palettes.office})
makeBuilding(buildings, {name="Maple Street Apartments", sign="MAPLE STREET", kind="Residential",
    x=112, z=-112, floors=5, width=58, depth=50, palette=palettes.apartment})
makeBuilding(buildings, {name="Grand Union Hotel", sign="GRAND UNION HOTEL", kind="Hotel",
    x=-115, z=112, floors=7, width=58, depth=52, palette=palettes.hotel})
makeBuilding(buildings, {name="Market Square", sign="MARKET SQUARE", kind="Retail",
    x=112, z=112, floors=3, width=62, depth=50, palette=palettes.retail})

local streetFurniture = folder(city, "StreetFurniture")
for _, pos in ipairs({{-68,-48},{68,-48},{-68,48},{68,48},{-205,0},{205,0},{0,-205},{0,205}}) do
    makeStreetLight(streetFurniture, pos[1], pos[2])
end
for _, pos in ipairs({{-80,-70},{80,-70},{-80,70},{80,70}}) do
    makeTree(streetFurniture, pos[1], pos[2], 0.9)
end

-- Build simple, articulated R6-style citizens without relying on catalog IDs.
local npcFolder = Workspace:FindFirstChild(NPC_FOLDER_NAME)
if not npcFolder then
    npcFolder = Instance.new("Folder")
    npcFolder.Name = NPC_FOLDER_NAME
    npcFolder.Parent = Workspace
else
    npcFolder:ClearAllChildren()
end

local npcStyles = {
    {name="Office Worker", role="Worker", shirt=Color3.fromRGB(52,77,102), pants=Color3.fromRGB(48,52,59), skin=Color3.fromRGB(224,181,145)},
    {name="Pedestrian", role="Civilian", shirt=Color3.fromRGB(145,79,64), pants=Color3.fromRGB(58,68,77), skin=Color3.fromRGB(190,137,102)},
    {name="Security Guard", role="Security", shirt=Color3.fromRGB(48,65,75), pants=Color3.fromRGB(42,48,53), skin=Color3.fromRGB(232,190,153)},
    {name="Shop Employee", role="Worker", shirt=Color3.fromRGB(66,104,79), pants=Color3.fromRGB(53,57,61), skin=Color3.fromRGB(205,158,126)},
    {name="City Resident", role="Civilian", shirt=Color3.fromRGB(112,91,130), pants=Color3.fromRGB(63,69,78), skin=Color3.fromRGB(151,104,78)},
}

local function makeCitizen(index, position)
    local style = npcStyles[(index - 1) % #npcStyles + 1]
    local model = Instance.new("Model")
    model.Name = style.name .. " " .. index
    model:SetAttribute("DisplayName", style.name .. " " .. index)
    model:SetAttribute("Role", style.role)
    model:SetAttribute("DialogueId", "city_npc_" .. index)
    model.Parent = npcFolder

    local skin = style.skin
    local function bodyPart(name, size, offset, color, material)
        local p = Instance.new("Part")
        p.Name = name
        p.Size = size
        p.CFrame = CFrame.new(position + offset)
        p.Color = color
        p.Material = material or Enum.Material.SmoothPlastic
        p.Anchored = false
        p.CanCollide = false
        p.Parent = model
        return p
    end

    local root = bodyPart("HumanoidRootPart", Vector3.new(2,2,1), Vector3.new(0,3,0), Color3.new(1,1,1))
    root.Transparency = 1
    local torso = bodyPart("Torso", Vector3.new(2,2,1), Vector3.new(0,3,0), style.shirt)
    local head = bodyPart("Head", Vector3.new(2,1,1), Vector3.new(0,4.5,0), skin)
    local leftArm = bodyPart("Left Arm", Vector3.new(1,2,1), Vector3.new(-1.5,3,0), style.shirt)
    local rightArm = bodyPart("Right Arm", Vector3.new(1,2,1), Vector3.new(1.5,3,0), style.shirt)
    local leftLeg = bodyPart("Left Leg", Vector3.new(1,2,1), Vector3.new(-0.5,1,0), style.pants)
    local rightLeg = bodyPart("Right Leg", Vector3.new(1,2,1), Vector3.new(0.5,1,0), style.pants)

    local function motor(name, p0, p1, c0, c1)
        local m = Instance.new("Motor6D")
        m.Name = name
        m.Part0 = p0
        m.Part1 = p1
        m.C0 = c0
        m.C1 = c1
        m.Parent = p0
    end
    motor("RootJoint", root, torso, CFrame.new(), CFrame.new())
    motor("Neck", torso, head, CFrame.new(0,1,0), CFrame.new(0,-0.5,0))
    motor("Left Shoulder", torso, leftArm, CFrame.new(-1,0.5,0), CFrame.new(0,0.5,0))
    motor("Right Shoulder", torso, rightArm, CFrame.new(1,0.5,0), CFrame.new(0,0.5,0))
    motor("Left Hip", torso, leftLeg, CFrame.new(-0.5,-1,0), CFrame.new(0,1,0))
    motor("Right Hip", torso, rightLeg, CFrame.new(0.5,-1,0), CFrame.new(0,1,0))

    local humanoid = Instance.new("Humanoid")
    humanoid.Name = "Humanoid"
    humanoid.DisplayName = style.name
    humanoid.WalkSpeed = 9 + (index % 4)
    humanoid.MaxHealth = 100
    humanoid.Health = 100
    humanoid.Parent = model
    model.PrimaryPart = root
    CollectionService:AddTag(model, "TalkableNPC")
    return model
end

local spawnPoints = {
    Vector3.new(-28, 2, 82), Vector3.new(28, 2, 82),
    Vector3.new(-55, 2, -55), Vector3.new(55, 2, -55),
    Vector3.new(-165, 2, 15), Vector3.new(165, 2, -15),
    Vector3.new(-15, 2, 165), Vector3.new(15, 2, -165),
    Vector3.new(-85, 2, 115), Vector3.new(85, 2, 115),
    Vector3.new(-85, 2, -115), Vector3.new(85, 2, -115),
}

for i, position in ipairs(spawnPoints) do
    makeCitizen(i, position)
end

-- Low-frequency wandering keeps the street populated without expensive constant pathfinding.
local function wander(npc)
    local humanoid = npc:FindFirstChildOfClass("Humanoid")
    local root = npc:FindFirstChild("HumanoidRootPart")
    if not humanoid or not root then return end
    task.spawn(function()
        while npc.Parent and humanoid.Health > 0 do
            task.wait(math.random(4, 9))
            local offset = Vector3.new(math.random(-24,24), 0, math.random(-24,24))
            local destination = root.Position + offset
            local path = PathfindingService:CreatePath({
                AgentRadius = 2, AgentHeight = 5, AgentCanJump = true,
                WaypointSpacing = 8,
            })
            local ok = pcall(function() path:ComputeAsync(root.Position, destination) end)
            if ok and path.Status == Enum.PathStatus.Success then
                for _, waypoint in ipairs(path:GetWaypoints()) do
                    if not npc.Parent or humanoid.Health <= 0 then break end
                    if waypoint.Action == Enum.PathWaypointAction.Jump then humanoid.Jump = true end
                    humanoid:MoveTo(waypoint.Position)
                    local reached = humanoid.MoveToFinished:Wait()
                    if not reached then break end
                end
            end
        end
    end)
end

for _, npc in ipairs(npcFolder:GetChildren()) do
    wander(npc)
end

print("[Superpower Ragdoll City] Generated detailed city block, furnished buildings and " .. #spawnPoints .. " talkable citizens.")
