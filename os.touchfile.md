***
:warning: **We have a new website!
[Visit now for the most update to date documentation](https://premake.github.io).**<br/>
&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;This wiki is no longer being maintained.
***

Updates the last modified date of a file without changing its contents.

```lua
ok, err = os.touchfile("filename")
```

### Parameters ###

`filename` is the file system path to the target file.

### Return Value ###

True if successful, otherwise nil and an error message.

### Availability ###

Premake 5.0 or later.