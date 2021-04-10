***
:warning: **We have a new website!
[Visit now for the most update to date documentation](https://premake.github.io).**<br/>
&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;This wiki is no longer being maintained.
***

Remove files from the file system.

```lua
os.remove("path", ...)
```

### Parameters ###

`path` is the file system path to be removed. Wildcard matches are supported, see [os.matchfiles](os.matchfiles) for examples.


### Return Value ###

True if successful, otherwise nil and an error message.


### Availability ###

Premake 5.0 or later.


### See Also ###

* [os.rmdir](os.rmdir)
* [os.matchfiles](os.matchfiles)


### Examples ###

```lua
local ok, err = os.remove{"**.bak", "**.log"}
if not ok then
	error(err)
end
```
