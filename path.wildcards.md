***
:warning: **We have a new website!
[Visit now for the most update to date documentation](https://premake.github.io).**<br/>
&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;This wiki is no longer being maintained.
***

Converts from Premake's simple wildcard syntax to a corresponding Lua pattern.

```lua
p = path.wildcards("pattern")
```

### Parameters ###

`pattern` is a file system path which may contain one more `\*` (shallow match) or `\*\*` (recursive match) sequences.


### Return Value ###

A Lua pattern string which is equivalent to the input pattern.


### Availability ###

Premake 4.0 or later.


### See Also ###

* [os.matchdirs](os.matchdirs)
* [os.matchfiles](os.matchfiles)
