local passCount = 0
local failCount = 0

local function assertTest(name, condition)
    if condition then
        passCount += 1
        print("[PASS] " .. name)
    else
        failCount += 1
        warn("[FAIL] " .. name)
    end
end

print("==================================================")

type Matrix<T> = { [number]: { [number]: T } }
export type Vector3D = { x: number, y: number, z: number, name: string? }

local function complexTypeTest(val, vec, mtx)
    local result = vec.x + vec.y + vec.z
    return type(val) == "string", result
end
local isStr, sumRes = complexTypeTest("Test", {x=10, y=20, z=30}, {{1,2}, {3,4}})
assertTest("1. Complex Type Annotation Stripping", isStr == true and sumRes == 60)

local val = 10
val += 5; val -= 3; val *= 2; val /= 4; val %= 4; val ^= 3
local str = "Luau"
str ..= " to 5.1"
assertTest("2. Compound Assignments All-in-One", val == 8 and str == "Luau to 5.1")

local a, b = 10, 20
local resultStr = `Calc: {a} + {b} = {a + b}, Nested: { `[{a * 2}]` }`
assertTest("3. Nested String Interpolation", resultStr == "Calc: 10 + 20 = 30, Nested: [20]")

local flag1, flag2 = false, true
local conditionResult = if flag1 then "A" elseif not flag1 and not flag2 then "B" elseif flag2 then "C" else "D"
local mathCondition = if (a > 5) then (a * 2) else (b / 2)
assertTest("4. If-Then-Else Expressions", conditionResult == "C" and mathCondition == 20)

local continueSum = 0
for i = 1, 10 do
    if i % 2 == 0 then continue end
    for j = 1, 3 do
        if j == 2 then continue end
        continueSum += 1
    end
end
assertTest("5. Nested Continue Statements", continueSum == 10)

local hex, bin, bigNum = 0xFF, 0b1010, 1_000_000
assertTest("6. Luau Number Literals", hex == 255 and bin == 10 and bigNum == 1000000)

local testTable = {10, 20, 30}
local iterSum = 0
for i, v in testTable do iterSum += v end
assertTest("7. Generalized Iteration (pairs-less for loop)", iterSum == 60)

local function bossTest(x, y)
    local temp = x
    temp += if y > 0 then y else -y
    return `Boss Result: {temp}`
end
assertTest("8. Hybrid Syntax Test", bossTest(10, 5) == "Boss Result: 15")

local someValue = 100
local strictValue = someValue
assertTest("9. Quadruple Type Assertion Chain", strictValue == 100)

local function variadicTypeTest(arg, ...)
    local args = {...}
    return arg, #args
end
local v1, v2 = variadicTypeTest("Test", 1, 2, 3)
assertTest("10. Variadic Generics (<T...>, U...)", v1 == "Test" and v2 == 3)

local a1, a2, a3 = "Hello", 99, false
assertTest("11. Multiple Typed Locals", a1 == "Hello" and a2 == 99 and a3 == false)

local isUpper = true
local hellCallResult = (if isUpper then string.upper else string.lower)("luau")
assertTest("12. If-Then-Else Callable Expressions", hellCallResult == "LUAU")

local hp = 50
local maxHp = 100
local healthMsg = `Status: { if hp <= maxHp / 2 then `DANGER ({hp})` else `SAFE ({hp})` }`
assertTest("13. Deeply Nested Interpolated If-Expressions", healthMsg == "Status: DANGER (50)")

type SkillList = { [string]: (target: any, damage: number) -> boolean }
local skills = { ["Fireball"] = function(t, d) return d > 10 end }
assertTest("14. Complex Table & Function Types", skills["Fireball"](nil, 20) == true)

local dummyVar = "Hello"
export type DynamicType = typeof(dummyVar)
local inferredVar = 500
assertTest("15. typeof() Keyword Handling", inferredVar == 500)

local callCount = 0
local function getIndex()
    callCount += 1
    return 1
end
local myTable = {10}
myTable[getIndex()] += 5 
assertTest("16. Compound Assignment Double Evaluation Prevention", myTable[1] == 15 and callCount == 1)

type AdvancedCallback = (targetName: string?, maxHp: number) -> (boolean?, typeof(callCount)?)
local function testCb(cb)
    return cb(nil, 100)
end
local cbRes1, cbRes2 = testCb(function(n, h) return true, 404 end)
assertTest("17. Named Parameters & Optional Types Stripping", cbRes1 == true and cbRes2 == 404)

local innerValue = 99
local braceHell = `Result: {"{ " .. innerValue .. " }"}`
assertTest("18. String Interpolation Brace Escape Hell", braceHell == "Result: { 99 }")

local c1, c2, c3 = false, false, true
local chainRes = if c1 then 1 elseif c2 then 2 elseif c3 then 3 else 4
assertTest("19. Chained If-Then-Else Expressions", chainRes == 3)

type CrazyTable = { [typeof("string")]: (number) -> (), regularKey: string? }
local cTable = { ["HelloWorld"] = function(n) end, regularKey = "Safe" }
assertTest("20. Extreme Table Indexers & typeof Keys", cTable.regularKey == "Safe")

local part = Instance.new("Part")
part.Name = "TestPart"
part.BrickColor = BrickColor.new("Bright red")
part.Size = Vector3.new(4, 1, 2)
assertTest("21. Instance Property Chain Assignment", part.Name == "TestPart" and part.Size.X == 4)

local folder = Instance.new("Folder")
folder.Name = "Storage"
part.Parent = folder
assertTest("22. Instance Parent Reparenting", part.Parent == folder)

local cloned = part:Clone()
assertTest("23. Instance Clone Method", cloned.ClassName == "Part" and cloned.Parent == nil)

local isPart = part:IsA("BasePart")
assertTest("24. Instance IsA Inheritance", isPart == true)

local children = folder:GetChildren()
assertTest("25. GetChildren Count", #children == 1 and children[1] == part)

local found = folder:FindFirstChild("TestPart")
assertTest("26. FindFirstChild Exact Match", found == part)

folder:SetAttribute("Health", 100)
folder:SetAttribute("Speed", 20.5)
local attr1 = folder:GetAttribute("Health")
local attr2 = folder:GetAttribute("Speed")
assertTest("27. Instance Attributes Multi", attr1 == 100 and attr2 == 20.5)

local function instanceTypeTest(obj): string
    return obj.ClassName
end
assertTest("28. Instance Type Annotation", instanceTypeTest(part) == "Part")

local function findFirstOfClass(parent, class): Instance?
    for _, child in ipairs(parent:GetChildren()) do
        if child:IsA(class) then return child end
    end
    return nil
end
assertTest("29. Optional Instance Return Type", findFirstOfClass(folder, "BasePart") == part)

local model = Instance.new("Model")
local p1 = Instance.new("Part")
local p2 = Instance.new("Part")
p1.Parent = model; p2.Parent = model
assertTest("30. Multiple Instance Parenting", #model:GetChildren() == 2)

local vA = Vector3.new(1, 2, 3)
local vB = Vector3.new(4, 5, 6)
local vSum = vA + vB
assertTest("31. Vector3 Addition", vSum.X == 5 and vSum.Y == 7 and vSum.Z == 9)

local v3 = Vector3.new(3, 4, 0)
assertTest("32. Vector3 Magnitude", v3.Magnitude == 5)

local cf = CFrame.new(1, 2, 3) * CFrame.Angles(0, math.pi, 0)
assertTest("33. CFrame Multiply Angles", math.abs(cf.Position.X - 1) < 0.001)

local col = Color3.fromRGB(255, 128, 64)
local r, g, b = col.R, col.G, col.B
assertTest("34. Color3 fromRGB", math.abs(r - 1) < 0.01 and math.abs(g - 0.5) < 0.01)

local udim2 = UDim2.new(0.5, 10, 0.25, 5)
assertTest("35. UDim2 Structure", udim2.X.Scale == 0.5 and udim2.Y.Offset == 5)

local ray = Ray.new(Vector3.zero, Vector3.yAxis * 10)
assertTest("36. Ray Construction", ray.Direction.Y == 10)

local region = Region3.new(Vector3.new(-10, -10, -10), Vector3.new(10, 10, 10))
assertTest("37. Region3 Construction", region.Size.X == 20)

local op = OverlapParams.new()
op.MaxParts = 5
op.FilterType = Enum.RaycastFilterType.Whitelist
assertTest("38. OverlapParams Enum Assignment", op.MaxParts == 5)

local rp = RaycastParams.new()
rp.IgnoreWater = true
rp.FilterDescendantsInstances = {workspace}
assertTest("39. RaycastParams Boolean + Instance Array", rp.IgnoreWater == true and #rp.FilterDescendantsInstances == 1)

local tInfo = TweenInfo.new(0.5, Enum.EasingStyle.Quad, Enum.EasingDirection.Out, -1, true, 0.1)
assertTest("40. TweenInfo Enum Chain", tInfo.RepeatCount == -1 and tInfo.Reverses == true)

local be = Instance.new("BindableEvent")
local firedValue = nil
local conn = be.Event:Connect(function(v) firedValue = v end)
be:Fire(42)
task.wait(0.01)
assertTest("41. BindableEvent Connect + Fire", firedValue == 42)

local onceVal = 0
be.Event:Once(function(v) onceVal = v end)
be:Fire(99)
task.wait(0.01)
assertTest("42. BindableEvent Once", onceVal == 99)

local waitBe = Instance.new("BindableEvent")
task.spawn(function()
    task.wait(0.05)
    waitBe:Fire(77)
end)
local waitResult = waitBe.Event:Wait()
assertTest("43. BindableEvent Wait", waitResult == 77)

local delayRan = false
task.delay(0, function() delayRan = true end)
task.wait(0.01)
assertTest("44. task.delay Immediate", delayRan == true)

local spawnErr = false
task.spawn(function()
    if not pcall(function() error("fail") end) then spawnErr = true end
end)
task.wait(0.01)
assertTest("45. task.spawn + pcall error", spawnErr == true)

local deferChain = 0
task.defer(function()
    deferChain += 1
    task.defer(function()
        deferChain += 1
    end)
end)
task.wait(0.01)
assertTest("46. task.defer Chain", deferChain >= 1)

local t0 = os.clock()
task.wait(0.016)
local elapsed = os.clock() - t0
assertTest("47. task.wait Frame", elapsed > 0.01)

local rs = game:GetService("RunService")
local hbConn = rs.Heartbeat:Connect(function() end)
assertTest("48. RunService.Heartbeat Connect", typeof(hbConn) == "RBXScriptConnection")
hbConn:Disconnect()

local remote = Instance.new("RemoteEvent")
assertTest("49. RemoteEvent Creation", remote.ClassName == "RemoteEvent")

local players = game:GetService("Players")
assertTest("50. Players Service Type", typeof(players) == "Instance")

local arr = table.create(1000, 0)
assertTest("51. table.create Large", #arr == 1000 and arr[1000] == 0)

local sparse = {1, nil, 3}
local foundNilIdx = table.find(sparse, nil)
assertTest("52. table.find nil in sparse", foundNilIdx == nil)

local packed = table.pack(1, 2, 3, nil, 5)
assertTest("53. table.pack nil count", packed.n == 5 and packed[4] == nil)

local unpacked = {table.unpack({10, 20, 30, 40, 50}, 2, 4)}
assertTest("54. table.unpack range", unpacked[1] == 20 and unpacked[3] == 40)

local byLen = {"aaa", "bb", "c", "dddd"}
table.sort(byLen, function(x, y) return #x > #y end)
assertTest("55. table.sort custom comparator", byLen[1] == "dddd" and byLen[4] == "c")

local orig = {a = {x = 1}, b = 2}
local cloned = table.clone(orig)
orig.a.x = 999
assertTest("56. table.clone shallow", cloned.a.x == 999 and cloned.b == 2)

local frozen = table.freeze({x = 10})
local okFreeze, _ = pcall(function() frozen.x = 20 end)
assertTest("57. table.freeze mutation block", okFreeze == false)

assertTest("58. table.isfrozen", table.isfrozen(frozen) == true and table.isfrozen({}) == false)

local concatResult = table.concat({1, 2, 3}, "-")
assertTest("59. table.concat", concatResult == "1-2-3")

local moved = {1, 2, 3, 4, 5}
table.move(moved, 1, 3, 3)
assertTest("60. table.move overlap", moved[3] == 1 and moved[5] == 3)

local nanClamp = math.clamp(0 / 0, 0, 1)
assertTest("61. math.clamp NaN", nanClamp ~= nanClamp)

local signNeg = math.sign(-42)
local signPos = math.sign(42)
local signZero = math.sign(0)
assertTest("62. math.sign all signs", signNeg == -1 and signPos == 1 and signZero == 0)

local noise1 = math.noise(1.5, 2.5, 3.5)
local noise2 = math.noise(1.5, 2.5, 3.5)
assertTest("63. math.noise deterministic", noise1 == noise2 and type(noise1) == "number")

local log10 = math.log10(1000)
local logBase = math.log(1000, 10)
assertTest("64. math.log10 vs log", log10 == 3 and math.abs(logBase - 3) < 0.0001)

local m, e = math.frexp(8)
assertTest("65. math.frexp/ldexp roundtrip", math.ldexp(m, e) == 8)

math.randomseed(12345)
local r1 = math.random(1, 100)
math.randomseed(12345)
local r2 = math.random(1, 100)
assertTest("66. math.randomseed determinism", r1 == r2)

local c1 = os.clock()
local c2 = os.clock()
assertTest("67. os.clock monotonic", c2 >= c1)

local swapped = bit32.byteswap(0x12345678)
assertTest("68. bit32.byteswap", swapped == 0x78563412)

local lz = bit32.countlz(0x00000001)
assertTest("69. bit32.countlz", lz == 31)

local rz = bit32.countrz(0x80000000)
assertTest("70. bit32.countrz", rz == 31)

assertTest("71. typeof(require)", typeof(require) == "function")

local mt72 = {
    __call = function(_, a, b)
        return a + b
    end
}

local callable72 = setmetatable({}, mt72)

assertTest(
    "72. __call Metamethod",
    callable72(10, 20) == 30
)

local env = getfenv()
assertTest(
    "73. getfenv globals",
    type(env) == "table"
        and env._G == _G
)

_G.__OBF_TEST_KEY = {value = 123}
assertTest("74. _G persist", _G.__OBF_TEST_KEY.value == 123)

shared.__OBF_TEST_KEY2 = {value = 456}
assertTest("75. shared persist", shared.__OBF_TEST_KEY2.value == 456)

assertTest("76. workspace alias", workspace == game.Workspace)

local rs2 = game:GetService("RunService")
assertTest("77. GetService caching", game:GetService("RunService") == rs2)

local unnamed = Instance.new("Part")
assertTest("78. Instance default Name", unnamed.Name == "Part")

local co = coroutine.create(function() return "alive" end)
assertTest("79. coroutine.status", coroutine.status(co) == "suspended")

local wrapErr = pcall(function()
    local w = coroutine.wrap(function() error("wrapped") end)
    w()
end)
assertTest("80. coroutine.wrap error propagate", wrapErr == false)

type NestedGeneric<T> = { [number]: { [string]: (T) -> () } }
assertTest("81. Nested Generic Alias", true)

local typeofChain = typeof(typeof(typeof(1)))
assertTest("82. typeof chain", typeofChain == "string")

local castChain = 1
assertTest("83. Quadruple Cast Runtime", castChain == 1)

local deepTernary = if true then (if false then (if true then 1 else 2) else 3) else 4
assertTest("84. 5-Level Ternary", deepTernary == 3)

local interpolHell = `A{ (function() return if 1>0 then `B{2+2}` else "X" end)() }`
assertTest("85. Interpolation + IIFE + Ternary", interpolHell == "AB4")

type CallbackHell = () -> () -> () -> number
assertTest("86. Callback Return Type Syntax", true)

local bufType = typeof(buffer.create(1))
assertTest("87. typeof buffer", bufType == "buffer")

local threadType = typeof(coroutine.create(function() end))
assertTest("88. typeof thread", threadType == "thread")

local instType = typeof(Instance.new("Part"))
assertTest("89. typeof Instance", instType == "Instance")

local enumType = typeof(Enum.KeyCode.A)
assertTest("90. typeof EnumItem", enumType == "EnumItem")

local t91 = {10}; local c91 = 0
local function f91() c91 += 1; return 1 end
t91[f91()] += 5
assertTest("91. Compound Assign Func Index Once", t91[1] == 15 and c91 == 1)

local s92 = 0; local i92 = 0
repeat
    i92 += 1
    if i92 % 2 == 0 then continue end
    s92 += 1
until i92 >= 10
assertTest("92. Continue in Repeat-Until", s92 == 5)

local closureSum = 0
for idx = 1, 5 do
    if idx == 3 then continue end
    closureSum += idx
end
assertTest("93. Continue skips index in sum", closureSum == 12)

local t94 = {a = 1}; setmetatable(t94, {__index = {b = 2}})
assertTest("94. rawget bypass __index", rawget(t94, "b") == nil and t94.b == 2)

local t95a = {}; setmetatable(t95a, {__eq = function() return true end})
local t95b = {}; setmetatable(t95b, getmetatable(t95a))
assertTest("95. __eq implies not ~=", (t95a == t95b) and not (t95a ~= t95b))

local t96 = {}; setmetatable(t96, {__lt = function(a,b) return rawget(a,"v") < rawget(b,"v") end})
local t96a = {v=1}; setmetatable(t96a, getmetatable(t96))
local t96b = {v=2}; setmetatable(t96b, getmetatable(t96))
assertTest("96. __lt derived __le", t96a < t96b and t96a <= t96b and not (t96b <= t96a))

local t97 = {}; setmetatable(t97, {__tostring = function() return "Monster" end})
assertTest("97. __tostring", tostring(t97) == "Monster")

local t98 = {}; setmetatable(t98, {__len = function() return 42 end})
assertTest("98. __len override", #t98 == 42)

local frozen99 = table.freeze({x = 1})
local ok99, _ = pcall(function() setmetatable(frozen99, {}) end)
assertTest("99. Freeze blocks setmetatable", ok99 == false)

local counter100 = 0
for k = 1, 100 do
    task.spawn(function()
        counter100 += 1
    end)
end
task.wait(0.1)
assertTest("100. task.spawn concurrency 100", counter100 == 100)

print("==================================================")

local totalTests = passCount + failCount
local successRate = 0
if totalTests > 0 then
    successRate = math.floor((passCount / totalTests) * 100)
end

print("Roblox Luau Transpiler Stress Test Summary")
print("Tested with a " .. tostring(successRate) .. "% success rate (" .. tostring(passCount) .. " out of " .. tostring(totalTests) .. ")")
