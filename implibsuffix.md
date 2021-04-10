***
:warning: **We have a new website!
[Visit now for the most update to date documentation](https://premake.github.io).**<br/>
&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;This wiki is no longer being maintained.
***

Specifies a file name suffix for the import library base file name. Import libraries are generated for Windows DLL projects.

```lua
implibsuffix ("suffix")
```

### Parameters ###

`suffix` is the new filename suffix.

### Applies To ###

Project configurations.

### Availability ###

Premake 4.0 or later.

### Examples ###

```lua
-- Add "-d" to debug versions of files
configuration "Debug"
   implibsuffix "-d"
```

### See Also ###

 * [implibname](implibname)
 * [implibdir](implibdir)
 * [implibextension](implibextension)
 * [implibprefix](implibprefix)
