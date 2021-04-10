***
:warning: **We have a new website!
[Visit now for the most update to date documentation](https://premake.github.io).**<br/>
&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;This wiki is no longer being maintained.
***

Premake provides an ever-growing list of build settings that you can tweak; the following table lists some of the most common configuration tasks with a link to the corresponding functions. For a comprehensive list of available settings and functions, see the [Project API](Project-API) and [Lua Library Additions](Lua-Library-Additions).

If you think something should be possible and you can't figure out how to do it, see [Getting Help](Getting-Help).

|                                                 |                                                          |
|-------------------------------------------------|----------------------------------------------------------|
| Specify the type of binary output (library, executable) | [kind](kind)                                     |
| Specify source code files                       | [files](files), [removefiles](Removing-Values)           |
| Define compiler or preprocessor symbols         | [defines](defines)                                       |
| Locate include files                            | [includedirs](includedirs)                               |
| Set up precompiled headers                      | [pchheader](pchheader), [pchsource](pchsource)           |
| Link libraries, frameworks, or sibling projects | [links](links), [libdirs](libdirs)                       |
| Enable debugging information                    | [flags](flags)                                           |
| Optimize for size or speed                      | [optimize](optimize)                                     |
| Add arbitrary build flags                       | [buildoptions](buildoptions), [linkoptions](linkoptions) |
| Set the name or location of compiled targets    | [targetname](targetname), [targetdir](targetdir)         |
