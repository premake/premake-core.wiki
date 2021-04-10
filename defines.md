***
:warning: **We have a new website!
[Visit now for the most update to date documentation](https://premake.github.io).**<br/>
&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;This wiki is no longer being maintained.
***

Adds preprocessor or compiler symbols to a project.

```lua
defines { "symbols" }
```

### Parameters ###

`symbols` specifies a list of symbols to be defined.

### Applies To ###

Project configurations.

### Availability ###

Premake 4.0 or later.

### Examples ###

Define two new symbols in the current project.

```lua
defines { "DEBUG", "TRACE" }
```

Symbols may also assign values.

```lua
defines { "CALLSPEC=__dllexport" }
```
