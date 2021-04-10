***
:warning: **We have a new website!
[Visit now for the most update to date documentation](https://premake.github.io).**<br/>
&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;This wiki is no longer being maintained.
***

Specifies a file name suffix for the compiled binary target.

```lua
targetsuffix ("suffix")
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
   targetsuffix "-d"
```

### See Also ###

 * [targetname](targetname)
 * [targetdir](targetdir)
 * [targetextension](targetextension)
 * [targetprefix](targetprefix)
