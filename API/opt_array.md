TApp API ([_opt_array.tcl_](https://bitbucket.org/bakkeby/tapp/src/master/opt_array.tcl))

-----

Provides package:

   - `tapp_lib 1.0`

-----

Available procs:

[TOC]

-----


### **opt_array::preset**

> Option preset: array
> 
> 
> This will enable the following proc options:
>        
>            <proc> init <location>        Initialises the array and sets a given
>                                          file location used for saving and loading
>                                          the array data to/from file
>            <proc> set <key> <value>      Sets a key in the array with a given value
>            <proc> get <key>              Retrieves a value from the array with a
>                                          given key
>            <proc> remove <key>           Removes a key / value from the array. Can
>                                          also be a string match pattern.
>            <proc> reset                  Clears / empties the array
>            <proc> dirty                  Returns 1 if the array has been altered
>                                          since it was first initialised or loaded,
>                                          returns 0 otherwise
>            <proc> save                   Saves the content of the array as plain
>                                          text to file defined by the location the
>                                          proc was initialised with
>            <proc> load                   Loads array data from the file location
>                                          specified by the init option
>            <proc> delete                 Deletes the file at the given location.
>                                          This action is irreversible, use with care.
>            <proc> keys                   Returns the available keys in the array,
>                                          equivalent of "array names"
>            <proc> location               Returns the file location where the array
>                                          data is stored (if defined)
>            <proc> exists <key>           Checks if a key exists in the array (as
>                                          opposed to "array exists" which checks
>                                          whether the array variable exists or not)
> 
> 
> 
> Synopsis:
> 
>        opt_array::preset { pname args }
> 
| Type  | Parameter Name | Parameter Value | Description                                                                            |
|------:|:---------------|:---------------:|:---------------------------------------------------------------------------------------|
| param | `pname`        |                 | The proc to add the options to                                                         |
|   see |                |                 | [`opt::proc`](https://bitbucket.org/bakkeby/tapp/wiki/API/opt#markdown-header-optproc) |
