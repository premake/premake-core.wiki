***
:warning: **We have a new website!
[Visit now for the most update to date documentation](https://premake.github.io).**<br/>
&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;This wiki is no longer being maintained.
***

Specify the startup project for a workspace.

```lua
startproject "name"
```

Startup projects are currently only supported by Visual Studio.

### Parameters ###

`name` is the name of the startup project. This should match the name provided in the call to project(), where the project is defined.

### Applies To ###

Workspaces.

### Availability ###

5.0 or later.

### Examples ###

```lua
workspace "MyWorkspace"
    configurations { "Debug", "Release" }
    startproject "MyProject2"

project "MyProject1"
    -- define project 1 here

project "MyProject2"
    -- define project 2 here
```