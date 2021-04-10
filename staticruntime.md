***
:warning: **We have a new website!
[Visit now for the most update to date documentation](https://premake.github.io).**<br/>
&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;This wiki is no longer being maintained.
***

staticruntime

```lua
staticruntime "value"
```

### Parameters ###

| Value      | Visual Studio                                 | XCode     | gmake     |
|------------|-----------------------------------------------|-----------|-----------|
| `on`       | Sets `<RuntimeLibrary>` to "MultiThreaded"    | No Effect | No Effect |
| `off`      | Sets `<RuntimeLibrary>` to "MultiThreadedDLL" | No Effect | No Effect |
| `default`  | Does not set a value for `<RuntimeLibrary>`   | No Effect | No Effect |

### Applies To ###

The `config` scope.

### Availability ###

Premake 5.0.0 alpha 12 or later.

### Examples ###

```lua
staticruntime "on"
```

