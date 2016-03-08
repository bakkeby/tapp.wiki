TApp API ([_esc_utils.tcl_](https://bitbucket.org/bakkeby/tapp/src/master/esc_utils.tcl))

-----

Provides package:

   - `escape_utils 1.0`

-----

Available procs:

[TOC]

-----


### **escape bash**

> Escapes a string for bash output.
> 
> 
> Synopsis:
>        
>           escape bash <input>
> 
> 
| Type   | Parameter Name | Parameter Value | Description                              |
|-------:|:---------------|:---------------:|:-----------------------------------------|
|  param | `input`        |                 | The input string to escape               |
| return |                |                 | The input string escaped for bash output |

### **escape entity**

> Escapes a string for entity output.
> 
> 
> Synopsis:
>        
>           escape entity <input>
> 
> 
| Type   | Parameter Name | Parameter Value | Description                                |
|-------:|:---------------|:---------------:|:-------------------------------------------|
|  param | `input`        |                 | The input string to escape                 |
| return |                |                 | The input string escaped for entity output |

### **unescape bash**

> Unescapes bash input.
> 
> 
> Synopsis:
>        
>           unescape bash <input>
> 
> 
| Type   | Parameter Name | Parameter Value | Description                 |
|-------:|:---------------|:---------------:|:----------------------------|
|  param | `input`        |                 | The bash string to unescape |
| return |                |                 | The input string unescaped  |

### **unescape entity**

> Unescapes entity input.
> 
> 
> Synopsis:
>        
>           unescape entity <input>
> 
> 
| Type   | Parameter Name | Parameter Value | Description                   |
|-------:|:---------------|:---------------:|:------------------------------|
|  param | `input`        |                 | The entity string to unescape |
| return |                |                 | The input string unescaped    |
