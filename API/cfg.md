TApp API ([_cfg.tcl_](https://bitbucket.org/bakkeby/tapp/src/master/cfg.tcl))

-----

Provides package:

   - `tapp_lib 1.0`

-----

Configuration facility.

The idea with this configuration package is to use the same naming convention as the array proc uses, i.e. we have cfg get, cfg set, cfg names etc.

A rather specific feature that is worth noting is that it is possible to have a configuration file automatically generated if it doesn't already exist when the application starts. If the configuration file has the same name as the application namespace, and the namespace contains a proc named "write_default_config", then that proc will be called (assuming that it will write the default configuration to disk).


| Type | Parameter Name           | Description                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                |
|-----:|:-------------------------|:-----------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------|
|  cfg | MASKED_CFG               | List of specific configuration items that should not be listed in full when doing cfg print. Defaults to HELP, ARGS and MOREARGS as these tend to contain a lot of data and is not particularly useful for debugging purposes.                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                             |
|  cfg | CFG_MULTI_LINE_SEPARATOR | Configuration items can span multiple lines if they have a trailing backslash at the end of each line. In most cases it is just fine to join each line adding up to one long string. Typically this will be a list of values to set a given configuration item to. In some special cases, however, the lines in themselves might be of relevance and the application may need to parse each line separately. This is where this configuration item comes in. By default this will be set to a space character meaning that each line is joined by a space. Setting the config to a pipe character or a null value (\u0) for example would allow the application to split the config value based on this character in order to process each line as a list. |

Available procs:

[TOC]

-----


### **cfg all**

> Returns all configuration values in key value form like one would expect from an "array get" call.
> 
> 
> Synopsis:
>        
>           cfg all
> 
> 
| Type   | Parameter Name | Parameter Value | Description                                     |
|-------:|:---------------|:---------------:|:------------------------------------------------|
| return |                |                 | All configuration items and values in list form |

### **cfg append**

> Appends a value to a given configuration item.
> 
> 
> Synopsis:
>        
>           cfg append <config> <value>
> 
> 
| Type  | Parameter Name | Parameter Value | Description                                   |
|------:|:---------------|:---------------:|:----------------------------------------------|
| param | `config`       |                 | Name of the configuration item to modify      |
| param | `value`        |                 | The value to append to the configuration item |

### **cfg disable**

> Disable functionality by setting a given configuration item to 0.
> 
> 
> Synopsis:
>        
>           cfg disable <config>
> 
> 
| Type  | Parameter Name | Parameter Value | Description                               |
|------:|:---------------|:---------------:|:------------------------------------------|
| param | `config`       |                 | Name of the configuration item to disable |

### **cfg disabled**

> Indicates whether a particular functionality (config item) is disabled.
> 
> 
> Synopsis:
>        
>           cfg disabled <config> ?<default>?
> 
> 
| Type   | Parameter Name | Parameter Value | Description                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                            |
|-------:|:---------------|:---------------:|:---------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------|
|  param | `config`       |                 | Name of the configuration item to check                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                |
|  param | `default`      |                 | The default value that should be used if the configuration item is not set. It should be clarified, however, that the default value here is in respect to the value of the configuration item and not whether it is disabled or not. E.g. passing in "1" as the default will mean that the configuration item is enabled by default meaning it is not disabled so 0 would be returned. Typically no default option is provided for this option as if a configuration item is not set then it will be interpreted as not being enabled. |
| return |                |                 | 1 if the configuration is disabled, 0 otherwise                                                                                                                                                                                                                                                                                                                                                                                                                                                                                        |

### **cfg enable**

> Enable functionality by setting a given configuration item to 1.
> 
> 
> Synopsis:
>        
>           cfg enable <config>
> 
> 
| Type  | Parameter Name | Parameter Value | Description                              |
|------:|:---------------|:---------------:|:-----------------------------------------|
| param | `config`       |                 | Name of the configuration item to enable |

### **cfg enabled**

> Indicates whether a particular functionality (config item) is enabled.
> 
> 
> Synopsis:
>        
>           cfg enabled <config> ?<default>?
> 
> 
| Type   | Parameter Name | Parameter Value | Description                                                                                                                                                                      |
|-------:|:---------------|:---------------:|:---------------------------------------------------------------------------------------------------------------------------------------------------------------------------------|
|  param | `config`       |                 | Name of the configuration item to check                                                                                                                                          |
|  param | `default`      |                 | The default value that should be used if the configuration item is not set.                                                                                                      |
| return |                |                 | 1 if the configuration is enabled, interpreted by the first character of the value being one of "1", "Y", "T", or "A" which should cover cases like "1", "Yes", "True", "Active" |

### **cfg exists**

> Checks whether a particular configuration item exists (is set).
> 
> 
> Synopsis:
>        
>           cfg exists <config>
> 
> 
| Type   | Parameter Name | Parameter Value | Description                                                     |
|-------:|:---------------|:---------------:|:----------------------------------------------------------------|
|  param | `config`       |                 | The name of the configuration item to check if it exists or not |
| return |                |                 | 1 if the configuration item is set, 0 otherwise                 |

### **cfg file**

> Loads a configuration file.
> 
> Specifies a configuration file to load configuration from.
> 
> Lines starting with a hash (#) are being treated as comments and will be ignored.
> 
> Lines starting with !include specifies other configuration files to be loaded. This can be used to store the common settings in a base configuration file and have environment specific files that only specifies configuration relevant for the given environment. The !include statements are processed as soon as they are found and loaded configuration files may themselves contain further !include statements.
> 
> Infinite loops are automatically detected and resolved. Configuration items set after a file has been loaded will override those set in the included file(s).
> 
> Multi-line configuration items are supported and will need a trailng backslash.
> 
> When a file is being loaded any configuration items previously set in the file is available through a Tcl variable with the same name. This does not work cross file loads, i.e. the configuration items set in an included file will not be available as a variable. Consider using configuration subsitution placeholders instead (e.g. %CONFIG_ITEM%).
> 
> 
> 
> Synopsis:
> 
>        cfg file file_name
> 
| Type  | Parameter Name | Parameter Value | Description                                              |
|------:|:---------------|:---------------:|:---------------------------------------------------------|
| param | `file_name`    |                 | The name of the file to load                             |
|   see |                |                 | cfg subst for more information on substitution variables |

### **cfg get**

> Retrieves the value of a given configuration item.
> 
> 
> Synopsis:
>        
>           cfg get <config> ?<default>?
> 
> 
| Type   | Parameter Name | Parameter Value | Description                                                                                   |
|-------:|:---------------|:---------------:|:----------------------------------------------------------------------------------------------|
|  param | `config`       |                 | Name of the configuration item to retrieve                                                    |
|  param | `default`      |                 | The default value to return if the config item is not set                                     |
| return |                |                 | The value of the configuration item if set, otherwise the passed in default value is returned |

### **cfg lappend**

> Like the list lappend proc this will list append a value to a given configuration item.
> 
> 
> Synopsis:
>        
>           cfg lappend <config> <value>
> 
> 
| Type  | Parameter Name | Parameter Value | Description                                        |
|------:|:---------------|:---------------:|:---------------------------------------------------|
| param | `config`       |                 | Name of the configuration item to add to           |
| param | `value`        |                 | The value to list append the configuration item to |

### **cfg load**

> Loads a set of configuration items and their values. Any existing configuration items that is present in the data being loaded will be overwritten without warning.
> 
> 
> Synopsis:
>        
>           cfg load ?<data>?
> 
> 
| Type  | Parameter Name | Parameter Value | Description                                                                          |
|------:|:---------------|:---------------:|:-------------------------------------------------------------------------------------|
| param | `data`         |                 | A list of key value pairs of configuration items and their respective values to load |

### **cfg names**

> Checks whether a particular configuration item exists (is set).
> 
> 
> Synopsis:
>        
>           cfg names ?<pattern>?
> 
> 
| Type   | Parameter Name | Parameter Value | Description                                                                                           |
|-------:|:---------------|:---------------:|:------------------------------------------------------------------------------------------------------|
|  param | `pattern`      |                 | A glob pattern to match the configuration names to list. Defaults to *, i.e. all configuration items. |
| return |                |                 | All configuration items that matches the given glob pattern                                           |

### **cfg print**

> Collate configuration items for print purposes.
> 
> This is mainly used for debugging purposes. The proc will generate a string output that lists all configuration items and their values. This in turn can be logged or printed to standard out.
> 
> 
> Synopsis:
>        
>           cfg print ?<pattern>?
> 
> 
| Type   | Parameter Name | Parameter Value | Description                                                                                                                                                              |
|-------:|:---------------|:---------------:|:-------------------------------------------------------------------------------------------------------------------------------------------------------------------------|
|  param | `pattern`      |                 | An optional glob pattern that can be used to only only include specific configuration items in the returned list. This can also be a list of glob patterns if necessary. |
| return |                |                 | A string on the form "<CONFIG> = <VALUE>" where each configuration item is separated by a newline.                                                                       |

### **cfg reset**

> This will clear all configuration items currently set.
> 
> This is primarily intended for test purposes where it may be necessary to start a test without any pre-existing configuration items set.
> 
> 
> Synopsis:
>        
>           cfg reset
> 

### **cfg set**

> Set the value of a given configuration item.
> 
> 
> Synopsis:
>        
>           cfg set <config> <value>
> 
> 
| Type  | Parameter Name | Parameter Value | Description                                |
|------:|:---------------|:---------------:|:-------------------------------------------|
| param | `config`       |                 | Name of the configuration item to set      |
| param | `value`        |                 | The value to set the configuration item to |

### **cfg subst**

> Substitute configuration placeholders with their relative configuration item values.
> 
> Configuration placeholders are uppercase alphanumeric strings wrapped with the % sign. Underscores are allowed. For example say we have the following string: "Tea ready in %TEA_DELAY% minutes". The %TEA_DELAY% placeholder here will be replaced by "5" if the configuration item TEA_DELAY is set to 5.
> 
> If the configuration item TEA_DELAY is not set, then the placeholder is left intact.
> 
> If the input is in itself a configuration item then the value of that will be substituted.
> 
> Note that substitution happens recursively, i.e. the configuration item that is substituting a placeholder may itself contain configuration placeholders. This also means that infinite loops are possible.
> 
> 
> Synopsis:
>        
>           cfg subst <text>
>           cfg subst <config> ?<default>?
> 
> 
| Type   | Parameter Name | Parameter Value | Description                                                                                                                                                                                                       |
|-------:|:---------------|:---------------:|:------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------|
|  param | `text`         |                 | The input string that contains configuration placeholders that need to be substituted                                                                                                                             |
|  param | `config`       |                 | The name of a configuration item to apply the substitution to                                                                                                                                                     |
|  param | `default`      |                 | Optional default value to return if the config item does not exist. If erroneously used in combination with substituting plain text (as opposed to a config item) then the default will simply override the text. |
| return |                |                 | The value of the input string (or config item) with configuration placeholders substituted                                                                                                                        |

### **cfg unload**

> Returns all configuration values of a given pattern in key value form like one would expect from an "array get" call.
> 
> 
> Synopsis:
>        
>           cfg unload ?<pattern>?
> 
> 
| Type   | Parameter Name | Parameter Value | Description                                                                                                                |
|-------:|:---------------|:---------------:|:---------------------------------------------------------------------------------------------------------------------------|
|  param | `pattern`      |                 | A glob pattern representing the configuration items to include in the unload. Defaults to *, i.e. all configuration items. |
| return |                |                 | All configuration items matching the glob pattern and their values in list form                                            |

### **cfg unset**

> Unset a particular configuration item.
> 
> 
> Synopsis:
>        
>           cfg unset ?<pattern>?
> 
> 
| Type  | Parameter Name | Parameter Value | Description                                                                                                                                      |
|------:|:---------------|:---------------:|:-------------------------------------------------------------------------------------------------------------------------------------------------|
| param | `pattern`      |                 | The name of the configuration item or a glob pattern representing the configuration items to unset. Defaults to *, i.e. all configuration items. |
