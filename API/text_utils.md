TApp API ([_text_utils.tcl_](https://bitbucket.org/bakkeby/tapp/src/master/text_utils.tcl))

-----

Provides package:

   - `tapp_lib 1.0`

-----

This deals with more or less common string manipulation tasks.

Most of the procedures in this namespace are intended for logging purposes.


-----

Available procs:

[TOC]

-----


### **text_utils::a_or_an**

> Just a simple proc that returns a or an depending on whether the next work starts with a vowel or is thought to be an acronym.
> 
> This is far from a fool-proof solution and will give the wrong article for certain words like "honour" for example.
> 
> 
> 
> Synopsis:
> 
>        text_utils::a_or_an { subject }
> 
| Type   | Parameter Name | Parameter Value | Description           |
|-------:|:---------------|:---------------:|:----------------------|
|  param | `subject`      |                 | The following word    |
| return |                |                 | a or an in lower case |

### **text_utils::capitalize_numbered_names**

> Proc to capitalise numbered names such as WW2, FF6, etc.
> 
> Any word not starting with letters and ending with digits will remain unchanged.
> 
> 
> 
> Synopsis:
> 
>        text_utils::capitalize_numbered_names { input }
> 
| Type   | Parameter Name | Parameter Value | Description                                      |
|-------:|:---------------|:---------------:|:-------------------------------------------------|
|  param | `input`        |                 | The string input to capitalise                   |
| return |                |                 | The string input with numbered names captialised |

### **text_utils::convert_clock_format_to_regexp**

> This proc attempts to generate a regular expression that should match date/time output produced with the given format.
> 
> 
> Example usage:
>   text_utils::convert_clock_format_to_regexp "%Y-%m-%d %H"
> 
> 
> would return:
>   ([0-9]{4})-(0[1-9]|1[0-2])-(0[1-9]|[1-2][0-9]|3[01]) ([0-1][0-9]|2[0-3])
> 
> Warning: Any locale-dependent format representations may not necessarily produce the right regular expression for all locales.
> 
> 
> 
> Synopsis:
> 
>        text_utils::convert_clock_format_to_regexp { format }
> 
| Type   | Parameter Name | Parameter Value | Description                                         |
|-------:|:---------------|:---------------:|:----------------------------------------------------|
|  param | `format`       |                 | The clock format to convert to a regular expression |
|    see |                |                 | http://www.tcl.tk/man/tcl8.5/TclCmd/clock.htm#M26   |
| return |                |                 | The regular expression matching the given format    |

### **text_utils::edify**

> A rather simplistic approach to converting a verb into the ed form by using lazy evaluation.
> 
> The proc uses some basic rules to determine whether the verb should get an additional consonant before the "ed" or if the the last character in the verb should be removed.
> 
> This proc was introduced for logging purposes to make the output more readable. For example say we have an action called "move" and we want to log "moved x to y" instead of the more sterile "action 'move' from x to y complete".
> 
> 
> Exaple conversions:
>        
>            action  ==> actioned
>            move    ==> moved
>            play    ==> played
>            plan    ==> planned
>            execute ==> executed
>            stop    ==> stopped
> 
> This is obviously only intended for the English language.
> 
> The approach here is generic and exceptions like "swam" or "read" are not considered.
> 
> 
> 
> Synopsis:
> 
>        text_utils::edify { verb }
> 
| Type   | Parameter Name | Parameter Value | Description                        |
|-------:|:---------------|:---------------:|:-----------------------------------|
|  param | `verb`         |                 | A given verb / string              |
| return |                |                 | The same string with "ed" appended |

### **text_utils::index_replace**

> Replace every index in a given string with a given char.
> 
> 
> 
> Synopsis:
> 
>        text_utils::index_replace { string indexes chars }
> 
| Type   | Parameter Name | Parameter Value | Description                                                                                                                                                                                                                                                 |
|-------:|:---------------|:---------------:|:------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------|
|  param | `string`       |                 | The base string                                                                                                                                                                                                                                             |
|  param | `indexes`      |                 | The indexes in the given string to replace with the given character (as in string index)                                                                                                                                                                    |
|  param | `chars`        |                 | The character (or characters) to replace the given indexes with, or alternatively a list of values to be distributed across the indexes respectively. If there are less values than indexes then the last value will be repeated for the remaining indexes. |
| return |                |                 | The modified string                                                                                                                                                                                                                                         |

### **text_utils::ingify**

> A rather simplistic approach to converting a verb into the ing form by using lazy evaluation.
> 
> The proc uses some basic rules to determine whether the verb should get an additional consonant before the ing or if the the last character in the verb should be removed.
> 
> This proc was primarily introduced for logging purposes to make the output more readable. For example say we have an action called "move" and we want to log "moving x to y" instead of the more sterile "action 'move' from x to y".
> 
> 
> Exaple conversions:
>        
>            action  ==> actioning
>            move    ==> moving
>            play    ==> playing
>            swim    ==> swimming
>            plan    ==> planning
>            execute ==> executing
>            read    ==> reading
> 
> This is obviously only intended for the English language.
> 
> The approach here is generic and will not work for all possible verbs.
> 
> 
> 
> Synopsis:
> 
>        text_utils::ingify { verb }
> 
| Type   | Parameter Name | Parameter Value | Description                         |
|-------:|:---------------|:---------------:|:------------------------------------|
|  param | `verb`         |                 | A given verb / string               |
| return |                |                 | The same string with "ing" appended |

### **text_utils::pad**

> Splits text into lines and adds padding on either the right or left side of each line, then joins and returns the text.
> 
> 
> 
> Synopsis:
> 
>        text_utils::pad { text padding { side left } }
> 
| Type  | Parameter Name | Parameter Value | Description                                                                           |
|------:|:---------------|:---------------:|:--------------------------------------------------------------------------------------|
| param | `text`         |                 | The text to add padding to                                                            |
| param | `padding`      |                 | What to pad the text with                                                             |
| param | `side`         |                 | What side of each line to add the padding to, either left or right (defaults to left) |

### **text_utils::string_capitalize**

> Proc to capitalise every word in a string.
> 
> If you need to capitalise only the first word in a sentence then have a look at "string totitle".
> 
> 
> For example:
>   set str "The cunning black crow tricked the lazy dog"
>   text_utils::string_capitalize $str
> 
> 
> would return:
>   The Cunning Black Crow Tricked The Lazy DogS
> 
> 
> 
> Synopsis:
> 
>        text_utils::string_capitalize { input }
> 
| Type   | Parameter Name | Parameter Value | Description              |
|-------:|:---------------|:---------------:|:-------------------------|
|  param | `input`        |                 | The string to capitalise |
| return |                |                 | The capitalised string   |

### **text_utils::text_to_dict**

> Converts a key-value pairs as text into a dict for lookup purposes.
> 
> 
> Synopsis:
> 
>        text_utils::text_to_dict { text {separator {=}} {keytolower 0} }
> 
| Type  | Parameter Name | Parameter Value | Description                                            |
|------:|:---------------|:---------------:|:-------------------------------------------------------|
| param | `text`         |                 | The text to parse                                      |
| param | `separator`    |                 | The key‑value separator, defaults to equals sign ( = ) |

### **text_utils::wrap_text**

> Procedure to wrap text based on whole words.
> 
> This can be used to optimise output to standard out by applying word wrap to the output before printing. The advantage of this is that the output may generally look better as the console wrapping will split words.
> 
> Lines are separated by the newline character.
> 
> 
> 
> Synopsis:
> 
>        text_utils::wrap_text {text text_width {word_separator { }}}
> 
| Type   | Parameter Name   | Parameter Value | Description                                                                       |
|-------:|:-----------------|:---------------:|:----------------------------------------------------------------------------------|
|  param | `text`           |                 | The text to apply word wrapping to                                                |
|  param | `text_width`     |                 | The maximum width of the text                                                     |
|  param | `word_separator` |                 | The character or string that separates each word, defaults to the space character |
| return |                  |                 | The word wrapped string                                                           |
