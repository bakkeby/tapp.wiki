TApp API ([_csv.tcl_](https://bitbucket.org/bakkeby/tapp/src/master/csv.tcl))

-----

Requires package:

   - [`csv`](http://wiki.tcl.tk/38945)

Provides package:

   - `csv_utils 1.0`

-----

This package provides some additional CSV related utilities on top of the tcllib csv package.


-----

Available procs:

[TOC]

-----


### **csv_utils::convert_to_ascii_table**

> Create an ASCII table containing the CSV data.
> 
> This will produce an ascii border around the CSV data for display purposes.
> 
> 
> Example usage:
>        
>           csv_utils::convert_to_ascii_table "Col1,Col2,Col3\nVal1,Val2,Val3\nVal4,Val5,Val6"
> 
> 
> This will return:
>        
>           +------+------+------+
>           | Col1 | Col2 | Col3 |
>           +------+------+------+
>           | Val1 | Val2 | Val3 |
>           +------+------+------+
>           | Val4 | Val5 | Val6 |
>           +------+------+------+
> 
> 
> 
> Synopsis:
> 
>        csv_utils::convert_to_ascii_table { csv_data args }
> 
| Type   | Parameter Name | Parameter Value | Description                                                                                                                                                                          |
|-------:|:---------------|:---------------:|:-------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------|
|  param | `csv_data`     |                 | The CSV data to convert                                                                                                                                                              |
| option | `‑‑separator`  |  `<character>`  | Indicates the CSV separator (the character that separates columns), defaults to comma (,)                                                                                            |
| option | `‑‑delimiter`  |  `<character>`  | Indicates the CSV delimiter (the character that wraps content), defaults to double quote                                                                                             |
|    see |                |                 | [`table_utils::convert_to_ascii_table`](https://bitbucket.org/bakkeby/tapp/wiki/API/table_utils#markdown-header-table_utilsconvert_to_ascii_table) for additional formatting options |
| return |                |                 | The CSV data in text format with an ASCII border                                                                                                                                     |

### **csv_utils::csv_to_table**

> Convert a CSV table into a list table (list of lists).
> 
> 
> 
> Synopsis:
> 
>        csv_utils::csv_to_table { csv_data args }
> 
| Type   | Parameter Name | Parameter Value | Description                                                                               |
|-------:|:---------------|:---------------:|:------------------------------------------------------------------------------------------|
|  param | `csv_data`     |                 | The CSV data to convert                                                                   |
| option | `‑‑separator`  |  `<character>`  | Indicates the CSV separator (the character that separates columns), defaults to comma (,) |
| option | `‑‑delimiter`  |  `<character>`  | Indicates the CSV delimiter (the character that wraps content), defaults to double quote  |
| return |                |                 | The table in list form                                                                    |

### **csv_utils::determine_number_of_columns**

> Determine the number of columns in a CSV data set.
> 
> Typically a CSV file contains an even number of columns, but in the case where they are not this proc can be used to find out what is the maximum number of columns in the given CSV data.
> 
> 
> 
> Synopsis:
> 
>        csv_utils::determine_number_of_columns { csv_data { separator , } { delimiter \" } }
> 
| Type   | Parameter Name | Parameter Value | Description                                            |
|-------:|:---------------|:---------------:|:-------------------------------------------------------|
|  param | `csv_data`     |                 | The data in CSV format                                 |
|  param | `separator`    |                 | Character that separates columns, defaults to comma    |
|  param | `delimiter`    |                 | Character that wraps content, defaults to double quote |
| return |                |                 | The maximum number of columns in the CSV data          |

### **csv_utils::identify_empty_columns**

> Identify empty columns in a CSV data set.
> 
> 
> 
> Synopsis:
> 
>        csv_utils::identify_empty_columns { csv_data { ignore_header 0 } args }
> 
| Type   | Parameter Name  | Parameter Value | Description                                                                                                                     |
|-------:|:----------------|:---------------:|:--------------------------------------------------------------------------------------------------------------------------------|
|  param | `csv_data`      |                 | The data in CSV format                                                                                                          |
|  param | `ignore_header` |                 | Indicates that the CSV data contains a header and that this should be ignored when determining whether a column is empty or not |
|  param | `separator`     |                 | Character that separates columns, defaults to comma                                                                             |
|  param | `delimiter`     |                 | Character that wraps content, defaults to double quote                                                                          |
| return |                 |                 | A list of indexes indicating empty columns                                                                                      |

### **csv_utils::remove_columns**

> Remove a column from a CSV data set.
> 
> 
> 
> Synopsis:
> 
>        csv_utils::remove_columns { csv_data indexes args }
> 
| Type   | Parameter Name | Parameter Value | Description                                            |
|-------:|:---------------|:---------------:|:-------------------------------------------------------|
|  param | `csv_data`     |                 | The data in CSV format                                 |
|  param | `indexes`      |                 | A list of indexes indicating which columns to remove   |
|  param | `separator`    |                 | Character that separates columns, defaults to comma    |
|  param | `delimiter`    |                 | Character that wraps content, defaults to double quote |
| return |                |                 | The CSV data set with the given columns removed        |

### **csv_utils::remove_empty_columns**

> Remove empty columns from a CSV data set.
> 
> If the data set contains some columns that are all empty then this proc can be used to remove those.
> 
> 
> 
> Synopsis:
> 
>        csv_utils::remove_empty_columns { csv_data { ignore_header 0 } args }
> 
| Type   | Parameter Name  | Parameter Value | Description                                                                                                                     |
|-------:|:----------------|:---------------:|:--------------------------------------------------------------------------------------------------------------------------------|
|  param | `csv_data`      |                 | The data in CSV format                                                                                                          |
|  param | `ignore_header` |                 | Indicates that the CSV data contains a header and that this should be ignored when determining whether a column is empty or not |
|  param | `separator`     |                 | Character that separates columns, defaults to comma                                                                             |
|  param | `delimiter`     |                 | Character that wraps content, defaults to double quote                                                                          |
| return |                 |                 | The CSV data with empty columns removed                                                                                         |

### **csv_utils::table_to_csv**

> Convert a tcl list table into a CSV table.
> 
> 
> 
> Synopsis:
> 
>        csv_utils::table_to_csv { table args }
> 
| Type   | Parameter Name | Parameter Value | Description                                                                               |
|-------:|:---------------|:---------------:|:------------------------------------------------------------------------------------------|
|  param | `table`        |                 | The tcl list table to convert                                                             |
| option | `‑‑separator`  |  `<character>`  | Indicates the CSV separator (the character that separates columns), defaults to comma (,) |
| option | `‑‑delimiter`  |  `<character>`  | Indicates the CSV delimiter (the character that wraps content), defaults to double quote  |
| return |                |                 | The table in CSV form                                                                     |
