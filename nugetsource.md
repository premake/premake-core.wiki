***
:warning: **We have a new website!
[Visit now for the most update to date documentation](https://premake.github.io).**<br/>
&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;This wiki is no longer being maintained.
***

Used to specify the NuGet package source. Only NuGet "galleries" are currently supported. Defaults to the official NuGet Gallery at nuget.org.

```lua
nugetsource "url"
```

### Parameters ###

`url` is the NuGet v3 feed URL.

### Applies To ###

The `project` scope.

### Availability ###

Premake 5.0.0 alpha 12 or later.

### Examples ###

```lua
nugetsource "https://api.nuget.org/v3/index.json"
```

### See Also ###

* [nuget](nuget)
