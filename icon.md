***
:warning: **We have a new website!
[Visit now for the most update to date documentation](https://premake.github.io).**<br/>
&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;This wiki is no longer being maintained.
***

Specifies the application icon resource.

```lua
icon ("name")
```

Currently, this is only used by Visual Studio C# projects.

### Parameters ###

`name` is the resource name of the icon.

### Applies To ###

Projects.

### Availability ###

Premake 5.0 or later.

### Examples ###

```lua
project "MyProject"
   icon "MyProject.ico"
```
