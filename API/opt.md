TApp API ([_opt.tcl_](https://bitbucket.org/bakkeby/tapp/src/master/opt.tcl))

-----

Provides package:

   - `opt 1.0`

-----

Create a proc that provides a variety of functions based on second class options.


-----

Available procs:

[TOC]

-----


### **opt::destroy**

> If the generated proc is only for temporary use then it can be destroyed.
> 
> Note that this proc will not unset the proc's namespace variable and that this will need to be dealt with separately in order to prevent memory leaks.
> 
> 
> 
> Synopsis:
> 
>        opt::destroy {name}
> 
| Type  | Parameter Name | Parameter Value | Description                    |
|------:|:---------------|:---------------:|:-------------------------------|
| param | `name`         |                 | The name of the proc to remove |

### **opt::explain**

> Returns a list of the proc options including the parameters and the body. Intended for debug situations.
> 
> 
> 
> Synopsis:
> 
>        opt::explain {name}
> 
| Type   | Parameter Name | Parameter Value | Description                                            |
|-------:|:---------------|:---------------:|:-------------------------------------------------------|
|  param | `name`         |                 | The name of the proc to list options for               |
| return |                |                 | The proc name along with the option parameter and body |

### **opt::get_namespace_var**

> For a given namespace proc returns the name of a namespace variable with the same name (in uppercase).
> 
> 
> For example:
>        
>           opt::get_namespace_var {::ns::etc::myproc}
> 
> 
> will return:
>        
>           ::ns::etc::MYPROC
> 
> 
> 
> Synopsis:
> 
>        opt::get_namespace_var { pname }
> 
| Type   | Parameter Name | Parameter Value | Description                                       |
|-------:|:---------------|:---------------:|:--------------------------------------------------|
|  param | `pname`        |                 | The proc name (including namespace)               |
| return |                |                 | The equivalent namespace variable (in upper case) |

### **opt::option**

> Adds options to the given proc.
> 
> 
> Synopsis:
>        
>           opt::option <proc> <option> <cmd> ?<option> <cmd>?
> 
> 
> Example:
>        
>           set pname [opt::proc good]
>           opt::option $pname morning [list puts {hello there}]
>           good morning
> 
> The above will create a proc good and specify an option "morning". Passing the "morning" option as an argument when calling the command "good" will result in "hello there" to be printed to standard out. Alternatively the proc parameter names and body can be passed in to define anonymous procs (or functions) evaluated through the "apply" command.
> 
> 
> Take special notes regarding the use of a Tcl body:
>        
>           - this will be arbitrary Tcl code that will run one level
>             below the calling code
>           - if namespace variables are used then they need to be
>             addressed in full, i.e. with the namespace prefix
> 
> 
| Type   | Parameter Name | Parameter Value | Description                                                                                                                                                                              |
|-------:|:---------------|:---------------:|:-----------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------|
|  param | `pname`        |                 | The proc name to add the option(s) for                                                                                                                                                   |
|  param | `option`       |                 | The name of the option to add, e.g. "get"                                                                                                                                                |
| option | `‑‑proc`       |                 | cmd       The proc to execute when the option is passed in, can be a list representing command followed by default arguments (like passing in the name of the namespace variable to use) |
| option | `‑‑params`     |    `<list>`     | Anonymous proc parameters, defaults to "args"                                                                                                                                            |
| option | `‑‑body`       |    `<code>`     | Anonymous Tcl body to execute when option is called                                                                                                                                      |
|    see |                |                 | code for proc [`opt_list::preset`](https://bitbucket.org/bakkeby/tapp/wiki/API/opt_list#markdown-header-opt_listpreset) for example usage                                                |
|    see |                |                 | [`opt::get_namespace_var`](https://bitbucket.org/bakkeby/tapp/wiki/API/opt#markdown-header-optget_namespace_var) in order to get hold of the proc's namespace variable                   |
|    see |                |                 | apply                                                                                                                                                                                    |

### **opt::proc**

> Create a single proc that can perform many actions depending on the options provided.
> 
> This is similar to the struct:: packages part of tcllib with the main difference being that you can add additional options / procs to call.
> 
> 
> Default proc options:
>        
>            <proc> options                Returns a list of the available options for
>                                          the proc
>            <proc> destroy                Deletes the generated proc / command. Note
>                                          that this will not unset any namespace
>                                          variables used. If this is used in a
>                                          context where procs are dynamically created
>                                          and destroyed / deleted then it is
>                                          recommended that the "destroy" option is
>                                          overridden by a proc that takes care of
>                                          any cleanup necessary.
> 
> 
> Synopsis:
>        
>           opt::proc <proc> ?options? ?options?
> 
> 
| Type   | Parameter Name | Parameter Value | Description                                                                                                                                  |
|-------:|:---------------|:---------------:|:---------------------------------------------------------------------------------------------------------------------------------------------|
|  param | `name`         |                 | The name of the new proc. The current namespace will be used if not specified.                                                               |
| option | `‑preset`      |    `<name>`     | Specifies which options that should be available when the proc is created. Available presets are: list and array                             |
|    see |                |                 | [`opt::option`](https://bitbucket.org/bakkeby/tapp/wiki/API/opt#markdown-header-optoption) for how to add custom options to the created proc |
|    see |                |                 | [`opt_array::preset`](https://bitbucket.org/bakkeby/tapp/wiki/API/opt_array#markdown-header-opt_arraypreset)                                 |
|    see |                |                 | [`opt_list::preset`](https://bitbucket.org/bakkeby/tapp/wiki/API/opt_list#markdown-header-opt_listpreset)                                    |
|    see |                |                 | http://tcllib.sourceforge.net/doc/                                                                                                           |
| return |                |                 | The name of the new proc including namespace                                                                                                 |
