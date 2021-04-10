***
:warning: **We have a new website!
[Visit now for the most update to date documentation](https://premake.github.io).**<br/>
&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;This wiki is no longer being maintained.
***

Checks for the existence of directory.

```lua
os.isdir("path")
```

### Parameters ###

`path` is the file system path to check.


### Return Value ###

**True** if a matching directory is found; **false** is there is no such file system path, or if the path points to a file instead of a directory.


### Availability ###

Premake 4.0 or later.


### See Also ###

* [os.isfile](os.isfile)
* [os.stat](os.stat)
