TApp API ([_args.tcl_](https://bitbucket.org/bakkeby/tapp/src/master/args.tcl))

-----

Provides package:

   - `tapp_lib 1.0`

-----

The application argument utility. Provides functionality for both proc and application parameter handling.


| Type | Parameter Name | Description                                                                                                                                                                            |
|-----:|:---------------|:---------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------|
|  cfg | AUTO_LOG_INIT  | Logs are automatically initialised after parsing the default TApp parameters. Defaults to enabled. Disable via config if the application at hand handles additional log configuration. |

Available procs:

[TOC]

-----


### **arg_utils::help**

> Prints out the help info to standard out.
> 
> 
> 
> Synopsis:
> 
>        arg_utils::help { args }
> 
| Type | Parameter Name | Parameter Value | Description                                                                                                                                                                                                                                               |
|-----:|:---------------|:---------------:|:----------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------|
|  cfg | `HELP`         |                 | Contains the help info text. If the %args% placeholder is present then this will be replaced with formatted arguments taken from the ARGS config item.                                                                                                    |
|  cfg | `ARGS`         |                 | The application arguments that can be passed in, this will override the description for any existing TApp parameters provided the short and long parameter names match. Should be a list on the form: {‑s ‑‑long} {description} {‑l ‑‑list} {description} |

### **arg_utils::init**

> Initialises the arg_utils by setting up the application parameters.
> 
> This is called automatically when the tapp library is being loaded.
> 
> 
> Synopsis:
> 
>        arg_utils::init args
> 

### **arg_utils::let**

> Shorthand proc to get a series of parameter values from a list of arguments.
> 
> Each parameter will be looked up in the list of arguments.
>   - if the parameter is not found then the default value will be used
>   - if the parameter is found then any following values will be used
>   - if the parameter is found, but isn't followed by any explicit values then
>        
>            it will default to 1 (as in true / enabled)
> 
> The value used is stored in a variable with the same name as the parameter (less any argument prefix) in the calling proc.
> 
> The parameters passed in have to have the argument prefix. The amount of prefixes denote whether it is a flag taking no values (e.g. -nocase) or a parameter with a value (e.g. --file ex.txt).
> 
> If parameters matching regular expressions is needed then have a look at param get.
> 
> 
> Synopsis:
>        
>           let $args [list param default param default ... param default] ?arg_prefix?
> 
> 
> Example:
>        
>           set args {--color red -enabled --list {d e f} --ignored yes}
>           let $args {
>                   color   {blue}
>                   list    {a b c}
>                   enabled {0}
>                   repeat  {no}
>           }
> 
> 
> Will result in the following variables being set:
>        
>           set color   {red}
>           set list    {d e f}
>           set enabled {1}
>           set repeat  {no}
> 
> 
| Type  | Parameter Name   | Parameter Value | Description                                                               |
|------:|:-----------------|:---------------:|:--------------------------------------------------------------------------|
| param | `arguments`      |                 | The list of arguments to search through                                   |
| param | `arg_list`       |                 | A list on the form <parameter> <default>, can contain multiple parameters |
| param | `remaining_args` |                 | Name of the variable to store the remaining args in                       |
| param | `arg_prefix`     |                 | The parameter prefix, defaults to hyphen (‑)                              |

### **param format**

> This procedure is responsible for formatting and aligning the passed in arguments for display purposes.
> 
> 
> 
> Synopsis:
> 
>        param format args
> 
| Type   | Parameter Name        | Parameter Value | Description                                                                                                                                                                                                                                                                                                                                                                                                                                                                                          |
|-------:|:----------------------|:---------------:|:-----------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------|
|  param | `args`                |                 | The arguments to format for display purposes                                                                                                                                                                                                                                                                                                                                                                                                                                                         |
|    cfg | `CONSOLE_WIDTH`       |                 | Determines the width of the console, note that this is automatically set by the [`tapp`](https://bitbucket.org/bakkeby/tapp/wiki/API/tapp) package on load if the core linux utility "tty" is available. Defaults to 80.                                                                                                                                                                                                                                                                             |
|    cfg | `HELP_ARG_WIDTH`      |                 | The width of the argument column, which determines where the argument comment column starts, defaults to 27.                                                                                                                                                                                                                                                                                                                                                                                         |
|    cfg | `HELP_ARG_INDENT`     |                 | Determines where the argument column starts, i.e. how much the arguments are indented. Defaults to 2.                                                                                                                                                                                                                                                                                                                                                                                                |
|    cfg | `HELP_ARG_PADDING`    |                 | Determines the padding needed when there are only one argument. The formatting utility displays up to two aliases for the same parameter, for example the help can be triggered by passing in either ‑h or ‑‑help. This would be listed as ‑h, ‑‑help in the output. The padding here is for when the ‑h parameter does not exist, in which case we need 4 spaces to align the ‑‑help parameter with other parameters. Defaults to 4. This is a config that one should generally not need to change. |
|    cfg | `EXIT_ON_ARG_FAILURE` |                 | By default TApp will exit when argument validation fails, i.e. an illegal parameter is passed in or a parameter expecting a file argument receives none. When exiting an error message will be written to standard err. This can be disabled by setting this configuration item to 0. The main risk of disabling this functionality is that it may not be clear to the end user that an argument passed in was not actually applied.                                                                 |
| return |                       |                 | The arguments formatted as text (string containing newlines)                                                                                                                                                                                                                                                                                                                                                                                                                                         |

### **param get**

> Procedure to retrieve the value of a given parameter from a list of arguments.
> 
> The number of argument prefixes (hyphen) determines the role of the argument passed in (either flags or parameters).
> 
> A single prefix indicates an optional flag (e.g. -flag) and will default to 1 if passed in. If a flag is followed by a value then this will not be taken into account as flags don't take values.
> 
> Two prefixes indicates a parameter and parameters are followed by an explicit value (e.g. --file ex.txt). If the following argument looks like another parameter (e.g. starting with the prefix) then it will default to 1 and a warning will be logged.
> 
> If more than one of the same parameter or flag is passed in then the last argument takes precedence and a warning will be logged.
> 
> Parameters and flags are case insensitive.
> 
> 
> Synopsis:
>        
>           param get <parameter> ?<default>? ?<list>?
> 
> 
> For example:
>        
>           set args [list -i 3 --file ex1.txt ex2.txt --sep {|} --num 1 --num 2}]
>           set file [param get --file]
>           set sep  [param get --sep {:}]
>           set i    [param get -i]
>           set num  [param get --num]
>           set dflt [param get --default {99}]
> 
> 
> will result in:
>        
>           set file {ex1.txt}; # because parameters takes maximum 1 value (use list)
>           set sep  {|};       # because parameter was found in args list
>           set i    {1};       # because flags (single hyphen) enable functionality
>           set num  {2};       # because the last parameter takes precedence
>           set dflt {99};      # because the parameter was not found in args list
> 
> 
| Type   | Parameter Name | Parameter Value | Description                                                                                                                                            |
|-------:|:---------------|:---------------:|:-------------------------------------------------------------------------------------------------------------------------------------------------------|
|  param | `param`        |                 | The parameter to search for (can be a regular expression)                                                                                              |
|  param | `default`      |                 | The default value if not found                                                                                                                         |
|  param | `arguments`    |                 | The list of arguments to search through, defaults to doing upvar to get hold of the proc's "args" variable if not defined.                             |
|  param | `arg_prefix`   |                 | The parameter prefix, defaults to hyphen (‑)                                                                                                           |
| return |                |                 | Empty string if the argument value was not found, the value if a single value was found or "1" if the argument was found to exist, but with no values. |

### **param join**

> Join arguments that are separated by a space.
> 
> Most parameter flags are just single values such as --debug, --stdout or --help.
> 
> Some parameters take a value and these would need to be joined in the parameter list before the parsing takes place. An example of this would be the --cset CONFIG_ITEM=my_value parameter that allows for individual config items to be overridden from the command line.
> 
> 
> 
> Synopsis:
> 
>        param join arguments { args_to_join {} }
> 
| Type   | Parameter Name | Parameter Value | Description                                                                                                                                                                                    |
|-------:|:---------------|:---------------:|:-----------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------|
|  param | `arguments`    |                 | The full list of command line parameters                                                                                                                                                       |
|  param | `args_to_join` |                 | List of parameters that take a value and needs to be joined (with the value) prior to the parameter parsing process taking place. Note that the items in this list can be regular expressions. |
| return |                |                 | The list of command line parameters with the given parameters joined if they exist. The order of the argument list is preserved.                                                               |

### **param parse**

> Parse the application arguments and take action based on registered parameters.
> 
> 
> Main responsibilities:
>        
>            - expand file arguments
>            - identify application parameters
>            - prioritise parameters that need to run prior to others
>            - perform the action that should be taken when the parameter is passed in
> 
> 
> Synopsis:
>        
>           param parse <arguments> ?<remaining_arguments_variable>?
> 
> 
> Example usage:
>        
>           param parse $argv remaining_args
> 
> 
> or alternatively:
>        
>           set remaining_args [param parse $argv]
> 
> 
| Type   | Parameter Name       | Parameter Value | Description                                                                                                                       |
|-------:|:---------------------|:---------------:|:----------------------------------------------------------------------------------------------------------------------------------|
|  param | `arguments`          |                 |                                                                                                                                   |
|  param | `remaining_args_var` |                 | The variable in which to store the remaining arguments (i.e. the ones that does not seem to be registered application parameters) |
|  param | `arg_prefix`         |                 | The parameter prefix, should always be a hyphen (‑) character                                                                     |
| return |                      |                 | The remaining application parameters that were not identified (same as stored in the remaining_args_var if provided)              |

### **param register**

> Register an application parameter.
> 
> 
> Synopsis:
>        
>           param register <short param> <long param> ?options?
> 
> 
> Example:
>        
>           param register -d --dry-run --config DRY_RUN
> 
> The above enables the config DRY_RUN when -d or --dry-run is passed in to the application.
> 
> 
> 
| Type   | Parameter Name   | Parameter Value | Description                                                                                                                                                                                                                                                                                                                                                                                                                                                                |
|-------:|:-----------------|:---------------:|:---------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------|
|  param | `short_param`    |                 | The short hand parameter, should be a single character                                                                                                                                                                                                                                                                                                                                                                                                                     |
|  param | `long_param`     |                 | The long version of the parameter                                                                                                                                                                                                                                                                                                                                                                                                                                          |
|  param | `args`           |                 | Additional options                                                                                                                                                                                                                                                                                                                                                                                                                                                         |
| option | `‑‑config`       |                 | Specifies a config item to modify when the parameter is passed in to the application                                                                                                                                                                                                                                                                                                                                                                                       |
| option | `‑‑config_value` |                 | The value to set the config item to when the parameter is passed in, defaults to 1 (enabled)                                                                                                                                                                                                                                                                                                                                                                               |
| option | `‑‑override`     |                 | If registering a parameter that already exists (like ‑d for example) then an error will be thrown. The ‑‑override flag allows for the application to override the existing parameter.                                                                                                                                                                                                                                                                                      |
| option | `‑‑comment`      |                 | The comment to display alongside the parameter when listing the help options                                                                                                                                                                                                                                                                                                                                                                                               |
| option | `‑‑body`         |                 | Specifies Tcl code that should be evaluated when the parameter is passed in (allows for more control). Existing variables: $values (or $value) containing the parameter argument (if any), $argument containing the original argument. The Tcl body will be evaluated in the namespace where the parameter was registered from. Do not use the "return" command within the body as this will cause parameter evaluation to stop abruptly resulting in undefined behaviour. |
| option | `‑‑log`          |                 | The message to log when the parameter has been evaluated. If not set and the parameter controls a config item then a default message is logged.                                                                                                                                                                                                                                                                                                                            |
| option | `‑‑max_args`     |                 | Sets the number of expected  arguments following the parameter, defaults to 0 (no arguments). This is primarily used when deducing whether unparameterised arguments (like files for example) belong as an argument to a parameter or not.                                                                                                                                                                                                                                 |
| option | `‑‑min_args`     |                 | Sets the minimum number of arguments to following the parameter. If the parameter is passed in, but fails to supply enough arguments then an error is thrown.                                                                                                                                                                                                                                                                                                              |
| option | `‑‑validation`   |                 | Apply validation to the parameter arguments. This can be used to check that a given input value is an integer, a file or directory for example. See [`arg_utils::param`](https://bitbucket.org/bakkeby/tapp/wiki/API/args#markdown-header-arg_utilsparam) validate for available options.                                                                                                                                                                                  |
| option | `‑‑priority`     |                 | Certain parameters need to be run prior to others and this allows for some control over the order in which they are processed. Defaults to 50.                                                                                                                                                                                                                                                                                                                             |
| option | `‑‑disporder`    |                 | Allows for some control over the order in which the parameters are displayed when listing options on the help output. Defaults to 20.                                                                                                                                                                                                                                                                                                                                      |
| option | `‑‑more_level`   |                 | Controls what parameters are displayed when the help section is listed. Defaults to 0, meaning the parameter info is displayed when the ‑‑help argument is passed to the application. If ‑‑help and ‑‑more is passed then parameters with a more level of 2 and below are displayed. If ‑‑‑more is passed in the parameters with a more_level of 3 and below are displayed, etc.                                                                                           |
| option | `‑‑unlisted`     |                 | Never list the parameter in the help info, this is an alias for ‑‑more_level ‑1                                                                                                                                                                                                                                                                                                                                                                                            |
| option | `‑‑morearg`      |                 | Only list the parameter when ‑‑more is passed in, this is an alias for ‑‑more_level 1                                                                                                                                                                                                                                                                                                                                                                                      |

### **param separate**

> Split file arguments based on the file type.
> 
> The names of the variables to store the result in are passed in to the proc, the procedure does not return any values.
> 
> 
> Example usage:
>        
>           param separate $argv params files directories
>           process_parameters $params
>           process_files $files
>           process_directories $directories
> 
> 
> 
> Synopsis:
> 
>        param separate arguments { app_var {} } { files_var {} } { dirs_var {} }
> 
| Type  | Parameter Name | Parameter Value | Description                                                                                      |
|------:|:---------------|:---------------:|:-------------------------------------------------------------------------------------------------|
| param | `arguments`    |                 | List of arguments passed to the script                                                           |
| param | `app_var`      |                 | The name of the variable to store application arguments as (this will be all non‑file arguments) |
| param | `files_var`    |                 | The variable name to store the file arguments as                                                 |
| param | `dirs_var`     |                 | The variable name to store the directory arguments as                                            |

### **param split**

> Procedure to split parameters based on a given prefix.
> 
> 
> For example:
>        
>           --type d -i --file ex1.txt ex2.txt --num 1 2 3
> 
> would be split up into a list on the form {param} {value...} {param} {value...} ...
> 
> 
> I.e.:
>        
>           {--type} {d} {-i} {} {--file} {ex1.txt ex2.txt} {--num} {1 2 3}
> 
> 
> 
> Synopsis:
> 
>        param split args
> 
| Type   | Parameter Name  | Parameter Value | Description                                                      |
|-------:|:----------------|:---------------:|:-----------------------------------------------------------------|
|  param | `arguments`     |                 | List of arguments to split                                       |
| option | `‑strip_prefix` |                 | Option to remove the prefix from the params in the returned list |
| option | `‑‑arg_prefix`  |                 | Specifies the prefix used, defaults to hyphen (‑)                |
| return |                 |                 | A list on the form {param} {value...} {param} {value...} ...     |

### **param update**

> This allows for an application to update a registered parameter. A common use case is to alter the description of what a given parameter does.
> 
> For example the default description for the --dry-run option may not be suitable for all applications.
> 
> 
> 
> Synopsis:
> 
>        param update short_param long_param args
> 
| Type  | Parameter Name | Parameter Value | Description                                            |
|------:|:---------------|:---------------:|:-------------------------------------------------------|
| param | `short_param`  |                 | The short hand parameter, should be a single character |
| param | `long_param`   |                 | The long version of the parameter                      |
| param | `args`         |                 | Additional options to specify what needs to be changed |
|   see |                |                 | param register for a list of available options         |

### **param validate**

> Validate an argument value.
> 
> 
> Possible validation checks:
>        
>           - any "string is" class   e.g. "integer", empty strings fail validation
>           - file                    input must be a regular file
>           - directory               input must be a directory (or not exist), the
>                                     application using the parameter is responsible
>                                     for creating the directory if it does not
>                                     already exist
>           - directory_exists        input must be an existing directory
>           - anyfile                 input file must exists (i.e. file or directory)
>           - nofile                  input must not be a file
> 
> 
> List of "string is" classes supported:
>        
>           alnum, alpha, ascii, control, boolean, digit,
>           double, entier, false, graph, integer, list,
>           lower, print, punct, space, true, upper,
>           wideinteger, wordchar, xdigit
> 
> 
> 
> Synopsis:
> 
>        param validate value validation_check
> 
| Type   | Parameter Name     | Parameter Value | Description                                                |
|-------:|:-------------------|:---------------:|:-----------------------------------------------------------|
|  param | `value`            |                 | The argument value to validate                             |
|  param | `validation_check` |                 | The validation check to apply                              |
| return |                    |                 | 1 if the value passed the validation check and 0 otherwise |
