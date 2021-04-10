***
:warning: **We have a new website!
[Visit now for the most update to date documentation](https://premake.github.io).**<br/>
&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;This wiki is no longer being maintained.
***

Specifies the target file extensions for a [custom build rule](Custom-Rules).

```lua
fileextension "ext"
```

### Parameters ###

`ext` is the target file extension for the rule, including the leading dot.


### Applies To ###

Rules.


### Availability ###

Premake 5.0 or later.


### Examples ###

```lua
rule "Cg"
  display "Cg Compiler"
  fileextension ".cg"
```


### See Also ###

* [Custom Rules](Custom-Rules)
* [rule](rule)
