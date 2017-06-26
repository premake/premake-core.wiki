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

function m.findTableDocs(tbl)
	printf("Table '%s'.", tbl)
	for name, f in pairs(_G[tbl]) do
		if type(f) == "function" and not os.isfile(tbl .. '.' .. name .. '.md') then
			printf("  No docs for '%s.%s'.", tbl, name)
			--local info = debug.getinfo(f, "Sl")
			--printf("  %s", info.source)
		end
	end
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

	-- find documentation for os.
	m.findTableDocs("os")
	m.findTableDocs("table")
	m.findTableDocs("path")
	m.findTableDocs("http")
	m.findTableDocs("buffered")
	m.findTableDocs("string")
	m.findTableDocs("term")
	m.findTableDocs("zip")
	m.findTableDocs("premake")

	printf("Global variables.")
	for name, f in pairs(_G) do
		if (type(f) ~= "function") and (type(f) ~= "table") and not os.isfile(name .. '.md') then
			printf("  No docs for '%s'.", name)
		end
	end

end
