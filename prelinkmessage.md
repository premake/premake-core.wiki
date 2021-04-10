***
:warning: **We have a new website!
[Visit now for the most update to date documentation](https://premake.github.io).**<br/>
&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;This wiki is no longer being maintained.
***

Specifies a message to display to the user before starting execution of any specified [pre-link commands](prelinkcommands).

```lua
prelinkmessage ("message")
```

### Parameters ###

`message` is the message to be displayed.

### Applies To ###

Project configurations.

### Availability ###

Premake 4.4 or later.

### Examples ###

```lua
project "MyProject"
   prelinkcommands { "copy dependencies/*.lib bin" }
   prelinkmessage "Copying dependencies..."
```

## See Also ##

* [prelinkcommands](prelinkcommands)
* [prebuildmessage](prebuildmessage)
* [postbuildmessage](postbuildmessage)