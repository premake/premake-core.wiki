***
:warning: **We have a new website!
[Visit now for the most update to date documentation](https://premake.github.io).**<br/>
&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;This wiki is no longer being maintained.
***

Specifies a message to display to the user before starting execution of any specified [post-build commands](postbuildcommands).

```lua
postbuildmessage ("message")
```

### Parameters ###

`message` is the message to be displayed.

### Applies To ###

Project configurations.

### Availability ###

Premake 5.0 or later.


### Examples ###

```lua
project "MyProject"
   postbuildcommands { "copy dependencies/*.lib bin" }
   postbuildmessage "Copying dependencies..."
```

### See Also ###

* [postbuildcommands](postbuildcommands)
* [prebuildmessage](prebuildmessage)
* [prelinkmessage](prelinkmessage)
