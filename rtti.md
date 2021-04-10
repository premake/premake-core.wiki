***
:warning: **We have a new website!
[Visit now for the most update to date documentation](https://premake.github.io).**<br/>
&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;This wiki is no longer being maintained.
***

Enable or disable [run-time type information](https://en.wikipedia.org/wiki/Run-time_type_information).

```lua
rtti ("value")
```

### Parameters ###

`value` is one of:

|         |                                                   |
|---------|---------------------------------------------------|
| Default | Use the toolset's default setting for run-time type information. |
| On      | Turn on RTTI.                                     |
| Off     | Turn off RTTI.                                    |

More values may be added by [add-on modules](Modules).


### Applies To ###

Project configurations.


### Availability ###

Premake 5.0 or later.


### See Also ###

* [exceptionhandling](exceptionhandling)
