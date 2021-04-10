***
:warning: **We have a new website!
[Visit now for the most update to date documentation](https://premake.github.io).**<br/>
&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;This wiki is no longer being maintained.
***

Returns a plural version of the provided string.

```lua
pl = string.plural("str")
```

### Parameters ###

`str` is the string to be made plural.


### Return Value ###

A plural version of the provided string.


### Availability ###

Premake 5.0 or later.


### Examples ###

```lua
-- returns "projects"
pl = string.plural("project")

-- returns "stories"
pl = string.plural("story")
```
