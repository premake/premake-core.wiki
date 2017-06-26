--
-- premake5.lua
-- Documentation testing / generation?
-- Copyright (c) 2017 Jason Perkins and the Premake project
--
local m = {}
local p = premake

newaction {
	trigger = "testdocs",
	shortname  = "Test Documentation",
	description = "Test if documentation for all public API's exist",
	execute = function()
		m.execute()
	end
}

local luaStandardFunctions = {
	"debug.debug",
	"debug.gethook",
	"debug.getinfo",
	"debug.getlocal",
	"debug.getmetatable",
	"debug.getregistry",
	"debug.getupvalue",
	"debug.getuservalue",
	"debug.sethook",
	"debug.setlocal",
	"debug.setmetatable",
	"debug.setupvalue",
	"debug.setuservalue",
	"debug.traceback",
	"debug.upvalueid",
	"debug.upvaluejoin",
	"io.close",
	"io.flush",
	"io.input",
	"io.lines",
	"io.open",
	"io.output",
	"io.popen",
	"io.read",
	"io.tmpfile",
	"io.type",
	"io.write",
	"math.abs",
	"math.acos",
	"math.asin",
	"math.atan",
	"math.ceil",
	"math.cos", 
	"math.deg", 
	"math.exp", 
	"math.floor",
	"math.fmod",
	"math.log",
	"math.max",
	"math.min",
	"math.modf",
	"math.rad",
	"math.random",
	"math.randomseed",
	"math.sin",
	"math.sqrt",
	"math.tan",
	"math.tointeger",
	"math.type",
	"math.ult",
	"os.clock",
	"os.date",
	"os.difftime",
	"os.execute",
	"os.exit",
	"os.getenv",
	"os.remove",
	"os.rename",
	"os.setlocale",
	"os.time",
	"os.tmpname",
	"string.byte",
	"string.char",
	"string.dump",
	"string.find",
	"string.format",
	"string.gmatch",
	"string.gsub",
	"string.len",
	"string.lower",
	"string.match",
	"string.pack",
	"string.packsize",
	"string.rep",
	"string.reverse",
	"string.sub",
	"string.unpack",
	"string.upper",
	"table.concat",
	"table.insert",
	"table.move",
	"table.pack",
	"table.remove",
	"table.sort",
	"table.unpack",
	"utf8.char",
	"utf8.codepoint",
	"utf8.codes",
	"utf8.len",
	"utf8.offset",
}

function getArgs(fun)
	local args = {}
	local hook = debug.gethook()

	local argHook = function( ... )
		local info = debug.getinfo(3)
		if 'pcall' ~= info.name then return end

		for i = 1, math.huge do
			local name, value = debug.getlocal(2, i)
			if '(*temporary)' == name then
				debug.sethook(hook)
				error('')
				return
			end
			table.insert(args,name)
		end
	end

	debug.sethook(argHook, "c")
	pcall(fun)

	return args
end


function m.findTableDocs(file, tbl)
	if (tbl == "_G") then
		return 
	end

	file:write("---\n")
	file:write("\n")

	printf("Table '%s'.", tbl)
	for name, f in pairs(_G[tbl]) do
		name = tbl .. '.' .. name
		if not table.contains(luaStandardFunctions, name) then
			if type(f) == "function" then
				file:write(string.format("* [%s](%s)\n", name, name))

				if not os.isfile(name .. '.md') then
					printf("  No docs for '%s'.", name)
					local args = getArgs(f)

					local output = io.open (name .. '.md', "w")
					output:write(string.format("%s - This document was generated, contribute by properly documenting this API.\n", name))
					output:write(string.format("\n"))
					output:write(string.format("```lua\n"))
					output:write(string.format("%s(%s)\n", name,  table.concat(args, ", ")))
					output:write(string.format("```\n"))
					output:write(string.format("\n"))
					output:write(string.format("### Parameters ###\n"))
					output:write(string.format("\n"))
					for k, n in ipairs(args) do
						output:write(string.format("* `%s` - needs documentation.\n", n))
					end
					output:write(string.format("\n"))
					output:write(string.format("### Availability ###\n"))
					output:write(string.format("\n"))
					output:write(string.format("Premake 5.0.0 alpha 12 or later.\n"))
					output:write(string.format("\n"))

					output.close()
				end
			end
		end
	end

	file:write("\n")
	print("")
end

function m.join(value)
	if type(value) == "string" then
		return value
	end
	return table.concat(value, "` and `")
end

function m.call(f)
	if f.kind == 'string' then
		return '"value"'
	end
	if f.kind == 'array' or f.kind == 'table' then
		return '{ "value" }'
	end
	if f.kind == 'path' then
		return '"path"'
	end
	if f.kind == 'list:string' then
		return '{ "string" }'
	end
	if f.kind == 'list:path' then
		return '{ "path" }'
	end
	if f.kind == 'list:directory' then
		return '{ "directory" }'
	end
	if f.kind == 'boolean' then
		return '"value"'
	end
	if f.kind == 'integer' then
		return '(int)'
	end
	if f.kind == 'list:keyed:path' then
		return '{ ["key"] = "path" }'
	end
	p.error("unknown kind '%s'", f.kind)
end

function m.paramName(f)
	if f.kind == 'string' then
		return 'value'
	end
	if f.kind == 'array' or f.kind == 'table' then
		return 'value'
	end
	if f.kind == 'path' then
		return 'path'
	end
	if f.kind == 'list:string' then
		return 'value'
	end
	if f.kind == 'list:path' then
		return 'path'
	end
	if f.kind == 'list:directory' then
		return 'directory'
	end
	if f.kind == 'boolean' then
		return 'value'
	end
	if f.kind == 'integer' then
		return 'int'
	end
	if f.kind == 'list:keyed:path' then
		return 'key, path'
	end
	p.error("unknown kind '%s'", f.kind)
end

function m.execute()
	print('Testing for documentation')

	-- find documentation for fields.
	printf("Fields.")
	for name, f in pairs(p.field._list) do
		if not os.isfile(name .. '.md') then
			printf("%s", name)

			local file = io.open (name .. '.md', "w")
			file:write(string.format("%s\n", name))
			file:write(string.format("\n"))
			file:write(string.format("```lua\n"))
			file:write(string.format("%s %s\n", name, m.call(f)))
			file:write(string.format("```\n"))
			file:write(string.format("\n"))
			file:write(string.format("### Parameters ###\n"))
			file:write(string.format("\n"))
			if f.kind == "boolean" then
				file:write(string.format("`value` one of:\n"))
				file:write(string.format("* `on`  - needs documentation.\n", n))
				file:write(string.format("* `off` - needs documentation.\n", n))
			elseif f.allowed then
				file:write(string.format("`%s` one of:\n", m.paramName(f)))
				for _, n in ipairs(f.allowed) do
					file:write(string.format("* `%s` - needs documentation.\n", n))
				end
			else
				file:write(string.format("`%s` - needs documentation.\n", m.paramName(f)))
			end
			file:write(string.format("\n"))
			file:write(string.format("### Applies To ###\n"))
			file:write(string.format("\n"))
			file:write(string.format("The `%s` scope.\n", m.join(f.scope)))
			file:write(string.format("\n"))
			file:write(string.format("### Availability ###\n"))
			file:write(string.format("\n"))
			file:write(string.format("Premake 5.0.0 alpha 12 or later.\n"))
			file:write(string.format("\n"))
			file:write(string.format("### Examples ###\n"))
			file:write(string.format("\n"))
			file:write(string.format("```lua\n"))
			file:write(string.format("%s %s\n", name, m.call(f)))
			file:write(string.format("```\n"))
			file:write(string.format("\n"))

			file:close()
		end
	end
	print("")

	-- find documentation for some known tables.
	local file = io.open ('Lua-Library-Additions.updated', "w")
	if file then
		m.findTableDocs(file, "buffered")
		m.findTableDocs(file, "criteria")
		m.findTableDocs(file, "debug")
		m.findTableDocs(file, "http")
		m.findTableDocs(file, "io")
		m.findTableDocs(file, "json")
		m.findTableDocs(file, "math")
		m.findTableDocs(file, "os")
		m.findTableDocs(file, "package")
		m.findTableDocs(file, "path")
		m.findTableDocs(file, "premake")
		m.findTableDocs(file, "string")
		m.findTableDocs(file, "table")
		m.findTableDocs(file, "term")
		m.findTableDocs(file, "utf8")
		m.findTableDocs(file, "zip")
	end

	printf("Global variables.")
	for name, f in pairs(_G) do
		if (type(f) ~= "table") and (type(f) ~= "function") and not os.isfile(name .. '.md') then
			printf("  No docs for '%s'.", name)
		end
	end
end
