***
:warning: **We have a new website!
[Visit now for the most update to date documentation](https://premake.github.io).**<br/>
&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;This wiki is no longer being maintained.
***

Specifies a message to display to the user before starting execution of any specified [pre-build commands](prebuildcommands).

```lua
prebuildmessage ("message")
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
   prebuildcommands { "copy dependencies/*.lib bin" }
   prebuildmessage "Copying dependencies..."
```

### See Also ###

* [prebuildcommands](prebuildcommands)
* [postbuildmessage](postbuildmessage)
* [prelinkmessage](prelinkmessage)
