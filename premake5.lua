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

function m.execute()
	print('Testing for documentation')

	-- find documentation for fields.
	printf("Fields.")
	for name, f in pairs(p.field._list) do
		if not os.isfile(name .. '.md') then
			printf("  No docs for '%s'.", name)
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
