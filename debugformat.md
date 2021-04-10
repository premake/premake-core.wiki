***
:warning: **We have a new website!
[Visit now for the most update to date documentation](https://premake.github.io).**<br/>
&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;This wiki is no longer being maintained.
***

Specifies the desired format of the debug information written to the output binaries.

```lua
debugformat "format"
```

### Parameters ###

`format` specifies the desired debug format:

| Value       | Description                                                                                 |
|-------------|---------------------------------------------------------------------------------------------|
| c7          | Specifies that MSVC should store debuginfo in the objects rather than a separate .pdb file. |

More values may be added by [add-on modules](Modules).

**Note for Visual Studio Users:** Use [editAndContinue](https://github.com/premake/premake-core/wiki/editAndContinue) to control the `/Zi` and `/ZI` switches; see [this discussion](https://github.com/premake/premake-core/issues/1425) for more information.

### Applies To ###

Project configurations.

### Availability ###

Premake 5.0 or later.

### See Also ###

- [editAndContinue](https://github.com/premake/premake-core/wiki/editAndContinue)

