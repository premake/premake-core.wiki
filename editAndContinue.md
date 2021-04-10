***
:warning: **We have a new website!
[Visit now for the most update to date documentation](https://premake.github.io).**<br/>
&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;This wiki is no longer being maintained.
***

Turns the edit-and-continue features of a toolset or platform on and off.

```lua
editAndContinue "value"
```

If no value is set for a configuration, the toolset's default setting (usually "On") will be used.

### Parameters ###

`value` is a boolean value, i.e. "On" or "Off".

### Applies To ###

Project configurations.

### Availability ###

Premake 5.0 or later.

### Examples ###

```lua
-- Turn off edit and continue
editAndContinue "Off"
```

### See Also ###

- [debugformat](https://github.com/premake/premake-core/wiki/debugformat)
