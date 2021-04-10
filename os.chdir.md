***
:warning: **We have a new website!
[Visit now for the most update to date documentation](https://premake.github.io).**<br/>
&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;This wiki is no longer being maintained.
***

Changes the current working directory.

```lua
ok, err = os.chdir("path")
```

### Parameters ###

`path` is the file system path to the new working directory.

### Return Value ###

**True** if successful, otherwise **nil** and an error message.

### Availability ###

Premake 4.0 or later.

### See Also ###

* [os.getcwd](os.getcwd)
* [os.mkdir](os.mkdir)
