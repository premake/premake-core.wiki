***
:warning: **We have a new website!
[Visit now for the most update to date documentation](https://premake.github.io).**<br/>
&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;This wiki is no longer being maintained.
***

Determines if a given file system path is absolute.

```lua
path.isabsolute("path")
```

### Parameters ###

`path` is the file system path to check.

### Return Value ###

True if the file system path is absolute, false otherwise. The tests include checking for a leading forward or backward slash, a dollar sign (indicating a environment variable), or a DOS drive letter.

### Availability ###

Premake 5.0 or later.

### See Also ###

* [path.getabsolute](path.getabsolute)
* [path.getrelative](path.getrelative)
