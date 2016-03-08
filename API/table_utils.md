TApp API ([_table_utils.tcl_](https://bitbucket.org/bakkeby/tapp/src/master/table_utils.tcl))

-----

Provides package:

   - `tapp_lib 1.0`

-----

This package deals with common tcl two-dimensional list tables (lists within lists).


-----

Available procs:

[TOC]

-----


### **table_utils::add_ascii_table_preset**

> Add application specific ASCII table presets for convenience.
> 
> 
> 
> Synopsis:
> 
>        table_utils::add_ascii_table_preset { name args }
> 
| Type  | Parameter Name | Parameter Value | Description                                                                                                                                                                 |
|------:|:---------------|:---------------:|:----------------------------------------------------------------------------------------------------------------------------------------------------------------------------|
| param | `name`         |                 | The name of the preset to set                                                                                                                                               |
| param | `args`         |                 | The default parameters the preset should use                                                                                                                                |
|   see |                |                 | [`table_utils::convert_to_ascii_table`](https://bitbucket.org/bakkeby/tapp/wiki/API/table_utils#markdown-header-table_utilsconvert_to_ascii_table) for available parameters |

### **table_utils::convert_to_ascii_table**

> Create an ASCII table from a multidimensional list for display purposes.
> 
> 
> Example usage:
>        
>           table_utils::convert_to_ascii_table [list\ 
>                   {Col1 Col2 Col3}\
>                   {Val1 Val2 Val3}\
>                   {Val4 Val5 Val6}\
>           ]
> 
> 
> This will return:
>        
>           |------|------|------|
>           | Col1 | Col2 | Col3 |
>           |------|------|------|
>           | Val1 | Val2 | Val3 |
>           |------|------|------|
>           | Val4 | Val5 | Val6 |
>           |------|------|------|
> 
> The below tries to explain what parameters control what aspect of the table generation.  When specifying the characters to use if less than four characters are specified in then the rest will default accordingly.
> 
>        
>             ‚----------------------------------‚--  --vb 1
>            /                                  /
>           /=====================\            /
>           X   Table Title       Z           /
>           /==========@==========@==========\        --hb 1
>           «   Col1   Y   Col2   Y   Col3   »        --header 1
>           X..........?..........?..........Z        --hlheader 1
>           <:--------:!:---------!---------:>        --alignment_row 1
>           (~~~~~~~~~~o~~~~~~~~~~o~~~~~~~~~~)        --hl 1
>           <   Val1   !   Val2   !   Val3   >
>           (~~~~~~~~~~o~~~~~~~~~~o~~~~~~~~~~)        --hl 1
>           <   Val4   !   Val5   !   Val6   >
>           \__________U__________U__________/        --hb 1
>                       \          \      \\\
>                        \          \       \
>                         \          \       ‛------  --vpadding 3
>                          ‛----------‛-------------  --vl 1
> 
> 
> The parameters needed to generate the above:
>        
>           --alignment_row 1
>           --col_align {c l r}
>           --colchars {! o @ U}
>           --rowchars {~ o ( )}
>           --borderchars {= _ < >}
>           --headerrowchars {. ? X Z}
>           --headercolchars {Y {} « »}
>           --edgechars {/ \\ \\ /}
>           --title {Table Title}
>           --title_colspan 2
>           --vpadding 3
> 
> 
> 
> Synopsis:
> 
>        table_utils::convert_to_ascii_table { data args }
> 
| Type   | Parameter Name     | Parameter Value | Description                                                                                                                                                                                                                                                                                                                        |
|-------:|:-------------------|:---------------:|:-----------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------|
|  param | `table`            |                 | The multidimensional list to generate the ASCII table from                                                                                                                                                                                                                                                                         |
|  param | `args`             |                 | Optional formatting arguments                                                                                                                                                                                                                                                                                                      |
| option | `‑‑header`         |     `<1/0>`     | Indicates whether a header is present in the table or not, defaults to 1                                                                                                                                                                                                                                                           |
| option | `‑‑title`          |   `<string>`    | Add an optional title at the top of the table                                                                                                                                                                                                                                                                                      |
| option | `‑‑title_colspan`  |   `<number>`    | The number of columns that the title should span. Defaults to all columns.                                                                                                                                                                                                                                                         |
| option | `‑‑border`         |     `<1/0>`     | Indicates whether ASCII border (vertical and horizontal) is enabled, defaults to enabled                                                                                                                                                                                                                                           |
| option | `‑‑hb`             |     `<1/0>`     | Indicates whether horizontal border is enabled or not, defaults to border value                                                                                                                                                                                                                                                    |
| option | `‑‑vb`             |     `<1/0>`     | Indicates whether vertical border is enabled or not, defaults to border value                                                                                                                                                                                                                                                      |
| option | `‑‑hl`             |     `<1/0>`     | Indicates whether to include horizontal line separator or not, defaults to enabled                                                                                                                                                                                                                                                 |
| option | `‑‑hlheader`       |     `<1/0>`     | Indicates whether to include a special horizontal line separator for the header or not, defaults to enabled                                                                                                                                                                                                                        |
| option | `‑‑alignment_row`  |     `<1/0>`     | Indicates that a special horizontal alignment row should be inserted. Required for certain table formats such as the markdown syntax used on github and bitbucket.                                                                                                                                                                 |
| option | `‑‑col_align`      |    `<list>`     | List indicating how each column is aligned. Used by the special horizontal line separator if applicable. The values are limited to: Left, Right and Center (l, r, c and empty string)                                                                                                                                              |
| option | `‑‑vl`             |     `<1/0>`     | Indicates whether to include vertical line separator or not, defaults to enabled                                                                                                                                                                                                                                                   |
| option | `‑‑borderchars`    |    `<list>`     | Specifies the characters used for the border. The list is on the form: "<top> <bottom> <left> <right>"                                                                                                                                                                                                                             |
| option | `‑‑edgechars`      |    `<list>`     | Specifies the edge characters where the borders meet. The list is on the form: "<top left> <top right> <bottom left> <bottom right>".                                                                                                                                                                                              |
| option | `‑‑rowchars`       |    `<list>`     | Specifies the row separator characters used. The list is on the form: "<row character> <column intersection> <left border> <right border>". The border characters overrides the main border.                                                                                                                                       |
| option | `‑‑colchars`       |    `<list>`     | Specifies the column separator characters used. The list is on the form: "<column character> <row intersection> <top border> <bottom border>". The border characters overrides the main border. The second value is the same as rowchars second value as they intersect. If both are set then the colchars value takes precedence. |
| option | `‑‑headerrowchars` |    `<list>`     | As ‑‑rowchars, but just applies to the header row                                                                                                                                                                                                                                                                                  |
| option | `‑‑headercolchars` |    `<list>`     | As ‑‑colchars, but just applies to the header row                                                                                                                                                                                                                                                                                  |
| option | `‑‑alignchars`     |    `<list>`     | Specifies the alignment characters used. Defaults to {‑ :}                                                                                                                                                                                                                                                                         |
| option | `‑‑vpadding`       |     `<1/0>`     | Indicates whether to include padding on the right and left sides of the vertical ASCII lines (space character). Value represents the number of spaces used. Defaults to being enabled.                                                                                                                                             |
| option | `‑‑hpadding`       |     `<1/0>`     | Indicates whether to include padding on the top and bottom sides of the horizontal ASCII lines. Value represents the number of spaces (rows) used. Defaults to being disabled.                                                                                                                                                     |
| return |                    |                 | The data in text format with an ASCII border                                                                                                                                                                                                                                                                                       |

### **table_utils::determine_number_of_columns**

> Determine the number of columns in a table.
> 
> Typically a table contains an even number of columns, but in the case where they are not this proc can be used to find out what is the maximum number of columns in the given table.
> 
> 
> 
> Synopsis:
> 
>        table_utils::determine_number_of_columns { table }
> 
| Type   | Parameter Name | Parameter Value | Description                                |
|-------:|:---------------|:---------------:|:-------------------------------------------|
|  param | `table`        |                 | The data in list format                    |
| return |                |                 | The maximum number of columns in the table |

### **table_utils::get_column_sizes**

> Procedure to get a list of max column sizes for a list table (list of lists).
> 
> 
> 
> Synopsis:
> 
>        table_utils::get_column_sizes { data }
> 
| Type   | Parameter Name | Parameter Value | Description                                          |
|-------:|:---------------|:---------------:|:-----------------------------------------------------|
|  param | `data`         |                 | A list containing lists representing rows in a table |
| return |                |                 | A list of maximum column sizes                       |

### **table_utils::identify_empty_columns**

> Process to identify columns that are empty in a tcl list table.
> 
> 
> 
> Synopsis:
> 
>        table_utils::identify_empty_columns { table { ignore_first_row 0 } }
> 
| Type   | Parameter Name     | Parameter Value | Description                                                                                                                |
|-------:|:-------------------|:---------------:|:---------------------------------------------------------------------------------------------------------------------------|
|  param | `table`            |                 | The tcl list table to search through                                                                                       |
|  param | `ignore_first_row` |                 | Indicates whether to ignore the first row when running the check. This is typically used when the table contains a header. |
| return |                    |                 | The list indexes of the columns that were found to be empty                                                                |

### **table_utils::remove_columns**

> Process to remove columns from a given tcl list table.
> 
> 
> 
> Synopsis:
> 
>        table_utils::remove_columns { table indexes }
> 
| Type   | Parameter Name | Parameter Value | Description                               |
|-------:|:---------------|:---------------:|:------------------------------------------|
|  param | `table`        |                 | The tcl list table to remove columns from |
|  param | `indexes`      |                 | The indexes of the columns to remove      |
| return |                |                 | The table with the columns removed        |
