TApp API ([_opt_list.tcl_](https://bitbucket.org/bakkeby/tapp/src/master/opt_list.tcl))

-----

Provides package:

   - `tapp_lib 1.0`

-----

Available procs:

[TOC]

-----


### **opt_list::preset**

> Option preset: list
> 
> 
> This will set / define the following proc options:
>        
>            <proc> init                   Initialises the list (setting it to empty)
>            <proc> add <value>            Adds a value to the given list. If the opt
>                                          proc is initialised with both the list
>                                          preset and contains the flag "-unique" then
>                                          the value will only be added if it does not
>                                          already exist. Returns the list index where
>                                          the value was added / exists.
>            <proc> get <index>            Retrieves a value from the list with a
>                                          given "ID" or index.
>            <proc> remove <index>         Removes a value from the list with a given
>                                          "ID" or index.  If this is a unique list
>                                          then the removed value will be replaced by
>                                          an empty string in order to preserve the
>                                          index order. Otherwise deleting a value
>                                          will shift the index order for all values
>                                          following the deleted value.
>            <proc> all <indexes>          Retrieves values from multiple indexes. The
>                                          returned values are returned in the order
>                                          of the given indexes.
>            <proc> reset                  Clears / empties the list
>            <proc> id <value> ?<opt>?     Retrieves the "ID" / index of the given
>                                          value by applying lsearch. See lsearch for
>                                          additional search options.
>            <proc> load <values> ?<opt>?  Loads multiple entries into the list. If
>                                          the option "-unique" is included as an
>                                          an option then each value will only be
>                                          added if it does not already exist.
>            <proc> unload                 Returns the list data
> 
> 
> 
> Synopsis:
> 
>        opt_list::preset { pname args }
> 
| Type  | Parameter Name | Parameter Value | Description                                                                            |
|------:|:---------------|:---------------:|:---------------------------------------------------------------------------------------|
| param | `pname`        |                 | The proc to add the options to                                                         |
|   see |                |                 | [`opt::proc`](https://bitbucket.org/bakkeby/tapp/wiki/API/opt#markdown-header-optproc) |
