***
:warning: **We have a new website!
[Visit now for the most update to date documentation](https://premake.github.io).**<br/>
&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;This wiki is no longer being maintained.
***

Sets the root namespace of a project.

```lua
namespace ("name")
```

By default, the root namespace for a project which match the target (assembly) name. This function allows you to override that default.

Currently, this is only applicable to Visual Studio C# projects.


### Parameters ###

`name` is the desired root namespace for the project.


### Applies To ###

Projects.


### Availability ###

Premake 5.0 or later.


### Examples ###

```lua
project "MyProject"
   namespace "MyCompany.MyProject"
```
