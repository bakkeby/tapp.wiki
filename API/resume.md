TApp API ([_resume.tcl_](https://bitbucket.org/bakkeby/tapp/src/master/resume.tcl))

-----

Provides package:

   - `resume 1.0`

-----

This package is intended for applications processing a lot of files and adds the possibility of keeping track of what files are being processed and which are still outstanding.

This allows for the application to continue processing the remainign files if the process was abrupted half-way for whatever reason.

This package relies on the array store utility for keeping track of remaining files to process.

Warning: Depending on the application's integration with the resume package the ‑‑resume parameter has to be passed in to the application in order to continue processing where the application left off if it was abrupted. Note that this typically this has to be done already on the next run, otherwise the risk is that the resume list will be cleared.

Warning: The list of remaining files to process will be written to disk for each file being processed which may generate a high I/O.


| Type | Parameter Name         | Description                                                                                                                                                                                                                                                                                |
|-----:|:-----------------------|:-------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------|
|  cfg | RESUME_TEMP_DIR        | The temporary directory to store the list of remaining files to process                                                                                                                                                                                                                    |
|  cfg | RESUME_FILE_PROCESSING | Indicates whether to [`resume`](https://bitbucket.org/bakkeby/tapp/wiki/API/resume) processing files after the process has been abrupted, this is generally enabled by passing ‑‑[`resume`](https://bitbucket.org/bakkeby/tapp/wiki/API/resume) or ‑‑continue parameter to the application |

Available procs:

[TOC]

-----


### **resume::add_files**

> Add files to the list of files to process.
> 
> 
> 
> Synopsis:
> 
>        resume::add_files { files }
> 
| Type  | Parameter Name | Parameter Value | Description                                                                                 |
|------:|:---------------|:---------------:|:--------------------------------------------------------------------------------------------|
| param | `files`        |                 | The files to add to the [`resume`](https://bitbucket.org/bakkeby/tapp/wiki/API/resume) list |

### **resume::commit**

> Commit or save any changes made to the resume data.
> 
> 
> Synopsis:
> 
>        resume::commit {}
> 

### **resume::finish**

> Mark the job as finished. This will delete the resume list and associated data.
> 
> 
> Synopsis:
> 
>        resume::finish {}
> 

### **resume::get_data**

> Retrieve custom data from the resume package.
> 
> 
> 
> Synopsis:
> 
>        resume::get_data { key }
> 
| Type   | Parameter Name | Parameter Value | Description                                                                        |
|-------:|:---------------|:---------------:|:-----------------------------------------------------------------------------------|
|  param | `key`          |                 | The name of the value to look up                                                   |
| return |                |                 | The value associated with the given key, or empty string if the key does not exist |

### **resume::has_more**

> Check whether there are more files to process.
> 
> 
> 
> Synopsis:
> 
>        resume::has_more {}
> 
| Type   | Parameter Name | Parameter Value | Description                                       |
|-------:|:---------------|:---------------:|:--------------------------------------------------|
| return |                |                 | 1 if there are more files to process, 0 otherwise |

### **resume::init**

> Initialises the resume package.
> 
> 
> Synopsis:
> 
>        resume::init {}
> 

### **resume::next**

> Get the next file to process.
> 
> 
> 
> Synopsis:
> 
>        resume::next {}
> 
| Type   | Parameter Name | Parameter Value | Description                                                                     |
|-------:|:---------------|:---------------:|:--------------------------------------------------------------------------------|
| return |                |                 | The next file to process, or empty string if there are no more files to process |

### **resume::parse_args**

> Parse resume package specific arguments.
> 
> The package specifically looks for the ‑‑resume and ‑‑continue parameters.
> 
> 
> 
> Synopsis:
> 
>        resume::parse_args { arguments }
> 
| Type   | Parameter Name | Parameter Value | Description                                                                                                                                                                        |
|-------:|:---------------|:---------------:|:-----------------------------------------------------------------------------------------------------------------------------------------------------------------------------------|
|  param | `arguments`    |                 | The application parameters to parse                                                                                                                                                |
| return |                |                 | The remaining arguments after parsing is complete (i.e. any arguments determined to not be relevant to the [`resume`](https://bitbucket.org/bakkeby/tapp/wiki/API/resume) package) |

### **resume::set_data**

> Add custom data as key value pairs to the resume package for later retrieval.
> 
> This typically represents internal settings or array data that is required if the application is to resume processing from a given point.
> 
> 
> 
> Synopsis:
> 
>        resume::set_data { key value }
> 
| Type  | Parameter Name | Parameter Value | Description                           |
|------:|:---------------|:---------------:|:--------------------------------------|
| param | `key`          |                 | The name of the value being set       |
| param | `value`        |                 | The data to set the associated key to |
