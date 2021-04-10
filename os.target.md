***
:warning: **We have a new website!
[Visit now for the most update to date documentation](https://premake.github.io).**<br/>
&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;This wiki is no longer being maintained.
***

Returns the name of the operating system currently being targeted.
See [system](system) for a complete list of OS identifiers.

The targeted OS may be overridden on the command line with the `--os` option.
```
$ premake5 --os=macosx xcode4
```

### Examples ###
```lua
print("Target os: " .. os.target())
```

### See Also ###
[system](system)

### Availability ###

Premake 5.0.0 alpha 12 or later.

