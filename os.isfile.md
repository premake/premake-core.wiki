***
:warning: **We have a new website!
[Visit now for the most update to date documentation](https://premake.github.io).**<br/>
&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;This wiki is no longer being maintained.
***

Checks for the existence of file.

```lua
os.isfile("path")
```

### Parameters ###

`path` is the file system path to check.


### Return Value ###

**True** if a matching file is found; **false** is there is no such file system path, or if the path points to a directory instead of a file.


### Availability ###

Premake 4.0 or later.


### See Also ###

* [os.isdir](os.isdir)
* [os.stat](os.stat)
