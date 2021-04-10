***
:warning: **We have a new website!
[Visit now for the most update to date documentation](https://premake.github.io).**<br/>
&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;This wiki is no longer being maintained.
***

Saves the current text color state and changes the color of future text printed to the console.
Use [term.popColor](term.popColor) to restore the previous color setting.

``` lua
term.pushColor(color)
```

### Parameters ###
* `color` - See the listing in [term.setTextColor](term.setTextColor)

### Example ###
``` lua
-- set text to green
term.pushColor(term.green)
print("Hello World")
```

### See Also ###
* [term.popColor](term.popColor)
* [term.getTextColor](term.getTextColor)
* [term.setTextColor](term.setTextColor)


### Availability ###

Premake 5.0.0 alpha 12 or later.

