***
:warning: **We have a new website!
[Visit now for the most update to date documentation](https://premake.github.io).**<br/>
&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;This wiki is no longer being maintained.
***

Function retrieves information about a file.

```lua
info = os.stat("path")
```

### Parameters ###

`path` is the file system path to the file for which to retrieve information.


### Return Value ###

If successful, a table of values:

|       |                             |
|-------|-----------------------------|
| mtime | Last modified timestamp     |
| size  | The file size in bytes      |


### Availability ###

Premake 4.4 or later.


### See Also ###

* [os.isdir](os.isdir)
* [os.isfile](os.isfile)
