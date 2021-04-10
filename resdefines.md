***
:warning: **We have a new website!
[Visit now for the most update to date documentation](https://premake.github.io).**<br/>
&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;This wiki is no longer being maintained.
***

Specifies preprocessor symbols for the resource compiler.

```lua
resdefines { "symbols" }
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
resdefines { "DEBUG", "TRACE" }
```

Symbols may also assign values.

```lua
resdefines { "CALLSPEC=__dllexport" }
```