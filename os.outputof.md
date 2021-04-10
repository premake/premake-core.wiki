***
:warning: **We have a new website!
[Visit now for the most update to date documentation](https://premake.github.io).**<br/>
&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;This wiki is no longer being maintained.
***

Runs a shell command and return the output.

```lua
result, errorCode = os.outputof("command")
```

### Parameters ###

`command` is a shell command to run.


### Return Value ###

The output and error code of the command.


### Availability ###

Premake 4.0 or later.


### Examples ###

```lua
-- Get the ID for the host processor architecture
local proc = os.outputof("uname -p")
```


### See Also ###

* [os.executef](os.executef)
