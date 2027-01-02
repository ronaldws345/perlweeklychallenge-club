#!/usr/bin/env lua

local Tap = require "Test.More"

local function abbrev_len(s)
    if type(s) ~= "string" then
        error("invalid parameter to abbrev_len - must be string", 0)
    end
    if not s:match('^[a-z]*$') then
        error("invalid parameter to abbrev_len - must be lower case letters", 0)
    end

    local len_m2 = #s -2
    if len_m2 > 0 then
        return s:sub(1, 1) .. len_m2 .. s:sub(-1)
    else
        return s
    end
end

local examples = {
    { ["in"] = "a",          out = "a"     },
    { ["in"] = "dig",        out = "d1g"   },
    { ["in"] = "internationalization",   out = "i18n" },
    { ["in"] = "weekly",     out = "w4y"   },
    { ["in"] = "perl",       out = "p2l"   },
    { ["in"] = "challenge",  out = "c7e"   },
}

for i, t in ipairs(examples) do
    local okp, abbrev = pcall(abbrev_len, t[ "in" ])
    if okp then
--      print(t[ "in" ] .. ":" .. t[ "out" ] .. ":" .. nv)
        ok(abbrev == t[ "out" ], t[ "in" ] .. ':' .. t[ 'out' ])
    else
        ok(false, tostring(abbrev))
    end
end

local invalid_param = table.pack("345", nil, "can't")

local invalid_rx = "^invalid parameter"
for i = 1, invalid_param.n do
    local p = invalid_param[ i ]
    local okp, abbrev = pcall(abbrev_len, p)
    if not okp then
        ok(string.match(tostring(abbrev), invalid_rx), 'invalid test')
    else
        ok(false, 'accepted invalid parameter')
    end
end

done_testing()
