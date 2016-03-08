TApp API ([_lang.tcl_](https://bitbucket.org/bakkeby/tapp/src/master/lang.tcl))

-----

Provides package:

   - `tapp_lib 1.0`

-----

This package provides a series of language additions to Tcl.

Most of these are for convenience while others are primarily for debugging purposes. All language additions (procs) are pure Tcl implementations.


-----

Available procs:

[TOC]

-----


### **tapp_lang::assert**

> Assert functionality for a Tcl application.
> 
> If the assert fails a Tcl error will be thrown.
> 
> 
> 
> Synopsis:
> 
>        tapp_lang::assert { expression }
> 
| Type  | Parameter Name | Parameter Value | Description                                                                                                                                                                    |
|------:|:---------------|:---------------:|:-------------------------------------------------------------------------------------------------------------------------------------------------------------------------------|
| param | `expression`   |                 | The expression to assert, for example $myVar == 1. The expression is run through a normal Tcl expr statement. If the expression evaluates to false then a Tcl error is thrown. |
|   see |                |                 | http://www.tcl.tk/man/tcl8.5/TclCmd/expr.htm                                                                                                                                   |

### **tapp_lang::clear**

> Short hand notation for setting variables to empty strings, but leaving them initialised.
> 
> This is typically used to reset variables in a for loop back to being empty strings.
> 
> 
> Synopsis:
>        
>           clear ?varName varName ...?
> 
> 
| Type  | Parameter Name | Parameter Value | Description                                    |
|------:|:---------------|:---------------:|:-----------------------------------------------|
| param | `varName`      |                 | The variable name to set to be an empty string |

### **tapp_lang::decr**

> This is essentially the opposite of the Tcl command "incr".
> 
> 
> To decrement a value in Tcl the usual approach is to increment a value with a negative value, for example:
> 
>        
>           incr i -1
>           incr i -2
> 
> 
> This proc is a short hand notation for the above, example usage:
> 
>        
>           decr i
>           decr i 2
> 
> 
> Synopsis:
>        
>           decr varName ?decrement?
> 
> 
| Type  | Parameter Name | Parameter Value | Description                                       |
|------:|:---------------|:---------------:|:--------------------------------------------------|
| param | `varName`      |                 | The local variable to decrement                   |
| param | `decrement`    |                 | How much to decrement the value by, defaults to 1 |
|   see |                |                 | http://www.tcl.tk/man/tcl8.5/TclCmd/incr.htm      |

### **tapp_lang::default**

> Short hand notation for checking whether a variable exists.
> 
> If it does not exist then set the variable to given default value.
> 
> 
> 
> Synopsis:
> 
>        tapp_lang::default { variable { default {} } }
> 
| Type   | Parameter Name | Parameter Value | Description                                           |
|-------:|:---------------|:---------------:|:------------------------------------------------------|
|  param | `variable`     |                 | The variable to check whether it exists               |
|  param | `default`      |                 | The value to set the variable to if it does not exist |
| return |                |                 | 1 if the variable was set, 0 otherwise                |

### **tapp_lang::do**

> This adds the rarely used do while functionality to Tcl.
> 
> 
> Synopsis:
>        
>           do command while test
> 
> 
> Example usage:
> 
>        
>           do {
>                   incr i
>                   lappend result $i
>           } while {$i < 3}
> 
> 
| Type  | Parameter Name | Parameter Value | Description                                                                   |
|------:|:---------------|:---------------:|:------------------------------------------------------------------------------|
| param | `command`      |                 | The command to execute, i.e. the body of the do while block                   |
| param | `while`        |                 | Expected to be plain text "while" for readability purposes, value is not used |
| param | `test`         |                 | The while test / condition as with a normal while loop                        |
|   see |                |                 | http://www.tcl.tk/man/tcl8.5/TclCmd/while.htm                                 |

### **tapp_lang::larrange**

> Re-arranges list entries based on options and patterns.
> 
> 
> For example:
>        
>           larrange -prioritise [list a b c] "c"
> 
> will prioritise the "c" element by moving it to the start of the list.
> 
> 
> Synopsis:
>        
>           larrange ?-option value ...? list pattern
> 
> 
| Type   | Parameter Name  | Parameter Value | Description                                                                                        |
|-------:|:----------------|:---------------:|:---------------------------------------------------------------------------------------------------|
| option | `‑prioritise`   |                 | Prioritise elements matching the given pattern by moving them to the start of the list             |
| option | `‑deprioritise` |                 | Deprioritise elements matching the given pattern by moving them to the end of the list             |
| option | `‑glob`         |                 | Use glob matching for:4 the pattern (default)                                                      |
| option | `‑regexp`       |                 | Use regexp matching for the pattern                                                                |
| option | `‑exact`        |                 | Pattern is a literal string that is compared for exact equality against each list element          |
| option | `‑list`         |                 | The list to re‑arrange                                                                             |
| option | `‑pattern`      |                 | The pattern that indicates which elements to arrange                                               |
| option | `‑patterns`     |                 | Declares a list of patterns / elements to arrange                                                  |
|  param | `list`          |                 | The list to re‑arrange, presumed to be the next to last parameter unless ‑list option is specified |
|  param | `pattern`       |                 | The pattern, presumed to be the last parameter unless the ‑pattern option is specified             |
| return |                 |                 | The re‑arranged list                                                                               |

### **tapp_lang::ldefault**

> Checks if a given index in a list is an empty string, and if so it will default it to the first non-empty value provided.
> 
> 
> 
> Synopsis:
> 
>        tapp_lang::ldefault { list index args }
> 
| Type  | Parameter Name | Parameter Value | Description                   |
|------:|:---------------|:---------------:|:------------------------------|
| param | `list`         |                 | The name of the list to check |
| param | `index`        |                 | The index in the list to use  |
| param | `args`         |                 | Possible default parameters   |

### **tapp_lang::lremove**

> Removes all list entries that matches any of the given elements.
> 
> 
> For example:
>        
>           lremove [list a {} b {} c] {}]
> 
> will remove all empty values from the list and return {a b c}
> 
> 
> Synopsis:
>        
>           lremove list ?element element ...?
> 
> 
| Type   | Parameter Name | Parameter Value | Description                              |
|-------:|:---------------|:---------------:|:-----------------------------------------|
|  param | `list`         |                 | The list to remove elements from         |
|  param | `element`      |                 | The element to remove from the list      |
| return |                |                 | The list with the given elements removed |

### **tapp_lang::lsplit**

> Splits a list into several based on the amount of variables passed in.
> 
> 
> For example splitting key value pairs:
>        
>           lsplit [list key1 val1 key2 val2 key3 val3] keys vals
> 
> 
> will result in:
>        
>           set keys {key1 key2 key3}
>           set vals {val1 val2 val3}
> 
> If there are not enough values to fulfil a whole set across all variables then the remaining values will be filled up with empty strings.
> 
> 
> Synopsis:
>        
>           lsplit list ?varname1? ?varname2? ... ?varnameN?
> 
> 
| Type  | Parameter Name | Parameter Value | Description                                          |
|------:|:---------------|:---------------:|:-----------------------------------------------------|
| param | `list`         |                 | The list of elements to split into several lists     |
| param | `args`         |                 | Two or more variable names to store the new lists in |

### **tapp_lang::nvl**

> Inspired by database systems the nvl (null value) will return the given default value if the variable does not exist, otherwise the value of the variable itself is returned.
> 
> 
> 
> Synopsis:
> 
>        tapp_lang::nvl { variable { default {} } }
> 
| Type   | Parameter Name | Parameter Value | Description                                                                                 |
|-------:|:---------------|:---------------:|:--------------------------------------------------------------------------------------------|
|  param | `variable`     |                 | The variable to check if it is defined or not                                               |
|  param | `default`      |                 | The value to return if the variable does not exist                                          |
| return |                |                 | The value of the variable if it exists, returns the provided default variable if it doesn't |

### **tapp_lang::prepend**

> This proc is the logical opposite of append.
> 
> The variable given will be get the value(s) prepended to it.
> 
> 
> Example usage:
>        
>           prepend str "_"
> 
> 
> is equivalent to:
>        
>           set str "_${str}"
> 
> 
> Synopsis:
>        
>           prepend varName ?value value ...?
> 
> 
| Type   | Parameter Name | Parameter Value | Description                                             |
|-------:|:---------------|:---------------:|:--------------------------------------------------------|
|  param | `varName`      |                 | The name of the variable to prepend the given string to |
|  param | `value`        |                 | The string to prepend the variable with                 |
|    see |                |                 | http://www.tcl.tk/man/tcl8.5/TclCmd/append.htm          |
| return |                |                 | The prepended string                                    |

### **tapp_lang::stack_trace**

> Log a stack trace at a required point in the execution of the script.
> 
> 
> Synopsis:
> 
>        tapp_lang::stack_trace {}
> 

### **tapp_lang::this**

> A reference from object orientation methodology where "this" refers to the current application or script running.
> 
> Note that symlinks are automatically resolved when looking up the real path of the running script.
> 
> This can be used to identify the script running and access resources that are located relative to the script installation directory.
> 
> 
> 
> Synopsis:
> 
>        tapp_lang::this {}
> 
| Type   | Parameter Name | Parameter Value | Description                                                                                                                   |
|-------:|:---------------|:---------------:|:------------------------------------------------------------------------------------------------------------------------------|
|    see |                |                 | [`file_utils::get_real_path`](https://bitbucket.org/bakkeby/tapp/wiki/API/file_utils#markdown-header-file_utilsget_real_path) |
| return |                |                 | The real path of the script running                                                                                           |

### **tapp_lang::this_dir**

> Returns the directory of the current script running.
> 
> 
> 
> Synopsis:
> 
>        tapp_lang::this_dir {}
> 
| Type   | Parameter Name | Parameter Value | Description                                                                                         |
|-------:|:---------------|:---------------:|:----------------------------------------------------------------------------------------------------|
|    see |                |                 | [`tapp_lang::this`](https://bitbucket.org/bakkeby/tapp/wiki/API/lang#markdown-header-tapp_langthis) |
| return |                |                 | The real path to the directory of the script running                                                |

### **tapp_lang::this_script**

> Returns the name of the script running.
> 
> 
> For example let's say we are running the following script:
>        
>           /path/to/examine.tcl
> 
> 
> calling the "this_script" procedure would return:
>        
>           examine
> 
> 
> 
> Synopsis:
> 
>        tapp_lang::this_script {}
> 
| Type   | Parameter Name | Parameter Value | Description                                           |
|-------:|:---------------|:---------------:|:------------------------------------------------------|
| return |                |                 | The name of the script running without file extension |

### **tapp_lang::touch**

> Short hand notation for initialising variables to empty strings.
> 
> Inspired by the unix tool with the same name for updating timestamps and/or creating new empty files.
> 
> Note that it does not set or change the variable if the variable already exists. Primarily used to ensure that variables exist.
> 
> 
> Example usage:
>        
>           touch someVar anotherVar
> 
> 
> is equivalent of:
>        
>           set someVar {}
>           set anotherVar {}
> 
> 
> Synopsis:
>        
>           touch ?varName varName ...?
> 
> 
| Type  | Parameter Name | Parameter Value | Description                                                                                                        |
|------:|:---------------|:---------------:|:-------------------------------------------------------------------------------------------------------------------|
| param | `varName`      |                 | The variable to initialise if it is currently undefined                                                            |
|   see |                |                 | Also see [`tapp_lang::default`](https://bitbucket.org/bakkeby/tapp/wiki/API/lang#markdown-header-tapp_langdefault) |

### **tapp_lang::vputs**

> Short hand notation for printing out the value of a set of variables.
> 
> This is primarily a development / debug tool that allows for a one-time inspection of variable values by printing to standard out.
> 
> 
> For example:
>        
>           vputs someVar anotherVar
> 
> 
> is equivalent of:
>        
>           puts "someVar = $someVar"
>           puts "anotherVar = $anotherVar"
> 
> While this may sometimes be useful in order to get to the bottom of an issue the general recommendation is to set up relevant tests instead.
> 
> 
> Synopsis:
>        
>           vputs ?varName varName ...?
> 
> 
| Type  | Parameter Name | Parameter Value | Description                                       |
|------:|:---------------|:---------------:|:--------------------------------------------------|
| param | `varName`      |                 | The name of the variable to print to standard out |
