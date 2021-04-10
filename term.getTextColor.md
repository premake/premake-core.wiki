***
:warning: **We have a new website!
[Visit now for the most update to date documentation](https://premake.github.io).**<br/>
&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;This wiki is no longer being maintained.
***

Retrieves the current color setting of text printed to the console

```lua
term.getTextColor()
```

### Parameters ###
None

### Return Value ###
The current color setting. One of the color values listed in [term.setTextColor](term.setTextColor)

### Example ###
``` lua
local currentColor = term.getTextColor()
print("Current color setting is: " .. currentColor)
```

### See Also ###
* [term.setTextColor](term.setTextColor)
* [term.pushColor](term.pushColor)
* [term.popColor](term.popColor)

### Availability ###

Premake 5.0.0 alpha 12 or later.

