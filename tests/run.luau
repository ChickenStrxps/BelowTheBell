local compiler = require("@lune/luau")
compiler.load(require("@lune/fs").readFile("src/Main.server.luau"))
local rules = require("../src/Rules")
local cost = 3
for n = 0, 100 do
    local left, earned = rules.bank(n)
    assert(left >= 0 and left + earned * cost == n)
    assert(earned == (n >= cost and 1 or 0))
end
assert(rules.air(4,true,5)==0 and rules.air(42,false,1)==45)
assert(rules.air(10,true,1.5)==8.5)
assert(not rules.audible(17.99,10) and rules.audible(18,10))
print("Rules passed")
