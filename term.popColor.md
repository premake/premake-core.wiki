***
:warning: **We have a new website!
[Visit now for the most update to date documentation](https://premake.github.io).**<br/>
&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;This wiki is no longer being maintained.
***

Returns the current console color setting and restores the previously saved color setting saved by the last call of [term.pushColor](term.pushColor)

``` lua
term.popColor()
```

### Parameters ###
None

### Return Value ###
* `nil` if the color stack is empty.
* The current color setting. One of the color values listed in [term.setTextColor](term.setTextColor)

### Example ###
``` lua
local currentColor = term.popColor()
print("Last color setting was: " .. currentColor)
```

### See Also ###
* [term.pushColor](term.pushColor)
* [term.getTextColor](term.getTextColor)
* [term.setTextColor](term.setTextColor)

### Availability ###

Premake 5.0.0 alpha 12 or later.

