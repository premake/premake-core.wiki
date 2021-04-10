***
:warning: **We have a new website!
[Visit now for the most update to date documentation](https://premake.github.io).**<br/>
&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;This wiki is no longer being maintained.
***

Specifies one or more shell commands to be executed to rebuild a [Makefile project](Makefile-Projects).

```lua
rebuildcommands { "commands" }
```

### Parameters ###

`commands` specifies a list of one or more shell commands to be executed. The commands may use [tokens](Tokens).

### Applies To ###

[Makefile projects](Makefile-Projects)

### Availability ###

Premake 5.0 or later.

### Examples ###

Use a [Makefile project](Makefile-Projects) to execute an external makefile.

```lua
workspace "MyWorkspace"
   configurations { "Debug", "Release" }

project "MyProject"
   kind "Makefile"

   buildcommands {
      "make %{cfg.buildcfg}"
   }

   rebuildcommands {
      "make %{cfg.buildcfg} rebuild"
   }

   cleancommands {
      "make clean %{cfg.buildcfg}"
   }

```

## See Also ##

* [Custom Build Commands](Custom-Build-Commands)
* [Makefile Projects](Makefile-Projects)
* [buildcommands](buildcommands)
* [buildmessage](buildmessage)
* [buildoutputs](buildoutputs)
* [cleancommands](cleancommands)
