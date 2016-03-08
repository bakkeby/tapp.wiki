TApp API ([_file_utils.tcl_](https://bitbucket.org/bakkeby/tapp/src/master/file_utils.tcl))

-----

Provides package:

   - `tapp_lib 1.0`

-----

File utilities package that deals with common file operations.

If dry-run is enabled then no harmful file operations will take place.


| Type | Parameter Name                | Parameter Value | Description                                                                                                                                                                                                                                                                                                                                                            |
|-----:|:------------------------------|:---------------:|:-----------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------|
|  cfg | FILE_DATE_PREFIX_FORMAT       |                 | The file date prefix format, defaults to "%Y.%m.%d."                                                                                                                                                                                                                                                                                                                   |
|  cfg | FILE_TIME_BY_DATE_PREFIX      |      <0/1>      | Whether to enable determining of time/date based on a prefix in the file name, defaults to disabled                                                                                                                                                                                                                                                                    |
|  cfg | FILE_TIME_BY_EXIF             |      <0/1>      | Whether to enable determining of time/date based on EXIF information or not, defaults to disabled                                                                                                                                                                                                                                                                      |
|  cfg | NEF_EXIF_CMD                  |                 | Determines what command to use in order to extract EXIF information from .NEF files. Defaults to "exiftool".                                                                                                                                                                                                                                                           |
|  see |                               |                 | http://www.sno.phy.queensu.ca/~phil/exiftool/                                                                                                                                                                                                                                                                                                                          |
|  cfg | FILE_TIME_MIDNIGHT_ADJUSTMENT |      <0/1>      | If the file was created after midnight, but before 5am, then use previous day instead. Only useful if we are looking for the date only. The primary use case here is for sorting photos where one might want pictures taken after midnight to still be placed in the previous day's folder, like for photos taken on New Year's Eve for example. Defaults to disabled. |
|  cfg | CHECKSUM_CMD                  |                 | The command to use to get the checksum of a file. Defaults to: md5sum "%file%". The %file% placeholder is substituted with the path to the file when the command is being executed.                                                                                                                                                                                    |

Available procs:

[TOC]

-----


### **file_utils::analyse**

> Analyse a file using file lstat and add additional info to the array data.
> 
> For the main elements in the returned array see the documentation for "file stat", typical values include the file ino ID, mtime, size, etc.
> 
> Note that if the file does not exist then the file stat info will not be available.
> 
> For the added elements see the list below.
> 
> 
> Example usage:
>        
>           array set DATA [file_utils::analyse Backup.tgz]
>           if {$DATA(digest) == {BROKEN_LINK}} {
>                   ...
>           }
> 
> 
> 
> Synopsis:
> 
>        file_utils::analyse { file }
> 
| Type    | Parameter Name | Parameter Value | Description                                                                                                                                                                         |
|--------:|:---------------|:---------------:|:------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------|
| element | `file`         |                 | The path of the file as passed in to the analyse proc                                                                                                                               |
| element | `path`         |                 | The absolute path to the file                                                                                                                                                       |
| element | `name`         |                 | The file name                                                                                                                                                                       |
| element | `ext`          |                 | The file extension                                                                                                                                                                  |
| element | `exists`       |                 | Whether the file exists or not                                                                                                                                                      |
| element | `type`         |                 | The file type, will be "null" if the file does not exist                                                                                                                            |
| element | `digest`       |                 | A short summary of what sort of file we are actually dealing with, will contain one of the following values: DIRECTORY, FILE, NON_EXISTING_FILE, BROKEN_LINK, SYMLINK, UNDETERMINED |
|   param | `file`         |                 | The file to analyse                                                                                                                                                                 |
|     see |                |                 | "file lstat" under http://www.tcl.tk/man/tcl8.5/TclCmd/file.htm#M21                                                                                                                 |
|  return |                |                 | The file info array in list form                                                                                                                                                    |

### **file_utils::append_file**

> Convenience proc to append content to a given file.
> 
> 
> 
> Synopsis:
> 
>        file_utils::append_file { file content }
> 
| Type  | Parameter Name | Parameter Value | Description                |
|------:|:---------------|:---------------:|:---------------------------|
| param | `file`         |                 | The file to append to      |
| param | `content`      |                 | The content/text to append |

### **file_utils::compare**

> This will compare two files based on the output of file_utils::analyse and may be used to find out whether the files are the same or whether they are different in one way or another.
> 
> 
> Typical usage:
> 
>   - find out if the files are the same (via symlink hardlink or copy)
>   - find out if one file is newer than the other
>   - find out if the two files are completely different but have the same name
>   - find duplicates
> 
> 
> Possible return values:
> 
>        
>           foreach return_code [file_utils::compare <file1> <file2>] {
>           	switch -- $return_code {
>           	NEITHER_EXISTS -
>           	ONLY_LEFT_EXISTS -
>           	ONLY_RIGHT_EXISTS {
>           		# One or both of the files doesn't exist
>           	}
>           	BOTH_EXISTS {
>           		# Generally expected return code
>           	}
>           	LEFT_<FILE_TYPE>_RIGHT_<FILE_TYPE> -
>           	DIFFERENT_TYPE {
>           		# The files compared are of completely different file types
>           		# Generated codes on the form LEFT_<FILE_TYPE>_RIGHT_<FILE_TYPE>
>           		# may also be returned e.g. LEFT_DIRECTORY_RIGHT_FILE
>           	}
>           	SAME_TYPE {
>           		# Generally expected return code
>           	}
>           	SAME_FILE {
>           		# Both files are referring to the same path
>           	}
>           	BOTH_SYMLINKS_TO_SAME_FILE -
>           	RIGHT_SYMLINK_TO_LEFT -
>           	LEFT_SYMLINK_TO_RIGHT {
>           		# One or both of the files are symlinks
>           	}
>           	HARDLINK {
>           		# Both files are hardlinked to the same file
>           	}
>           	DUPLICATE {
>           		# The two files are duplicates
>           	}
>           	LEFT_NEWER_THAN_RIGHT -
>           	RIGHT_NEWER_THAN_LEFT -
>           	SAME_MTIME {
>           		# One of the files are newer than the other or have the same
>           		# modification time
>           	}
>           	LEFT_LARGER_THAN_RIGHT -
>           	RIGHT_LARGER_THAN_LEFT -
>           	SAME_SIZE {
>           		# One of the files are larger than the other or have the same
>           		# size
>           	}
>           	DIFFERENT_FILES {
>           		# Generally expected return code
>           	}
>           	MAD_SCIENTIST {
>           		# This should never happen
>           	}
>           	default {
>           	}
>           	}
>           }
> 
> 
> 
> Synopsis:
> 
>        file_utils::compare { file1 file2 }
> 
| Type   | Parameter Name | Parameter Value | Description                           |
|-------:|:---------------|:---------------:|:--------------------------------------|
|  param | `file1`        |                 | The first file                        |
|  param | `file2`        |                 | The file to compare to the first file |
| return |                |                 | A list of relevant return codes       |

### **file_utils::decode_human_readable_size**

> Procedure to convert a size in human readable format into bytes.
> 
> 
> Example usage:
>        
>           file_utils::decode_human_readable_size 2.1M
> 
> this would return "2202010".
> 
> 
> 
> Synopsis:
> 
>        file_utils::decode_human_readable_size { size }
> 
| Type   | Parameter Name | Parameter Value | Description                                          |
|-------:|:---------------|:---------------:|:-----------------------------------------------------|
|  param | `size`         |                 | The size in human readable form, e.g. 952K, 1.5M, 7G |
| return |                |                 | The size in bytes                                    |

### **file_utils::delete_file**

> Delete a given file.
> 
> Warning: Files will be permanently deleted, moving files to a designated "trash" directory is recommended unless you are absolutely sure of what you are doing.
> 
> 
> 
> Synopsis:
> 
>        file_utils::delete_file { file }
> 
| Type   | Parameter Name | Parameter Value | Description                            |
|-------:|:---------------|:---------------:|:---------------------------------------|
|  param | `file`         |                 | The file to permanently delete         |
| return |                |                 | 1 if the file was deleted, 0 otherwise |

### **file_utils::determine_dest**

> Determines the destination directory based on a given prefix.
> 
> 
> 
> Synopsis:
> 
>        file_utils::determine_dest { prefix destination }
> 
| Type   | Parameter Name | Parameter Value | Description                                                                                                                                                                |
|-------:|:---------------|:---------------:|:---------------------------------------------------------------------------------------------------------------------------------------------------------------------------|
|  param | `prefix`       |                 | A given prefix, f.ex. "2013‑11‑23"                                                                                                                                         |
|  param | `destination`  |                 | The root directory, f.ex. /path/to/                                                                                                                                        |
| return |                |                 | The destination directory, i.e. /path/to/2013‑11‑23 if the directory does not already exist, otherwise the existing directory is returned, e.g. /path/to/2013‑11‑23.Photos |

### **file_utils::determine_file_time**

> This proc determines the time/date of a given file according to a set of rules depending on configuration.
> 
> This is primarily intended for applications that deals with images and sorting.
> 
> If the given file does not exist then an error is thrown.
> 
> 
> The priority order is as follows:
> 
>        
>           - if the file contains a date prefix then that is used
>           - otherwise then EXIF data is used if available
>           - finally the file modification time is used if the above fails
> 
> See the FILE_TIME_* config items for details.
> 
> 
> 
> Synopsis:
> 
>        file_utils::determine_file_time { file { format {} } }
> 
| Type   | Parameter Name | Parameter Value | Description                                                                                               |
|-------:|:---------------|:---------------:|:----------------------------------------------------------------------------------------------------------|
|  param | `file`         |                 | The file to determine the time for                                                                        |
|  param | `format`       |                 | The output format to return the time in, if not provided the time will be returned in seconds since epoch |
| return |                |                 | The determined time in seconds or the given format                                                        |

### **file_utils::ensure_exists**

> Ensure that a destination directory exists.
> 
> If the directory does not already exist then it will be created. If a dry-run is performed then no directories will be created.
> 
> 
> 
> Synopsis:
> 
>        file_utils::ensure_exists { dest }
> 
| Type  | Parameter Name | Parameter Value | Description                    |
|------:|:---------------|:---------------:|:-------------------------------|
| param | `dest`         |                 | The directory to ensure exists |

### **file_utils::expand_file**

> Tests a file matching pattern such as file*.txt and returns a list of files that matches.
> 
> If no files matches then an empty string is returned.
> 
> 
> 
> Synopsis:
> 
>        file_utils::expand_file { pattern }
> 
| Type   | Parameter Name | Parameter Value | Description                                                                     |
|-------:|:---------------|:---------------:|:--------------------------------------------------------------------------------|
|  param | `pattern`      |                 | The file pattern to check                                                       |
| return |                |                 | A list of files that matched the pattern, or an empty list if no files matched. |

### **file_utils::file_size**

> Procedure to calculate the total size for a given set of files or directories.
> 
> Warning: This proc can be very resource intensive, use with care.
> 
> If the unix utility "du" for reporting disk usage is available then that will be used to determine directory sizes, otherwise directories will be processed recursively.
> 
> 
> Synopsis:
>        
>           file_utils::file_size ?file file ...?
> 
> 
| Type   | Parameter Name | Parameter Value | Description                                          |
|-------:|:---------------|:---------------:|:-----------------------------------------------------|
|  param | `file`         |                 | The file or directory to get the total file size for |
| return |                |                 | The total size of the given files                    |

### **file_utils::file_type**

> Returns the file type of the given file.
> 
> 
> 
> Synopsis:
> 
>        file_utils::file_type { file }
> 
| Type   | Parameter Name | Parameter Value | Description                                                           |
|-------:|:---------------|:---------------:|:----------------------------------------------------------------------|
|  param | `file`         |                 | The file to retrieve the file type for                                |
| return |                |                 | The file type of the given file, or "text" if the file does not exist |

### **file_utils::file_writable**

> Convenience proc to check whether a file is writable.
> 
> If the file does not exist the proc will check whether the directory of the given file is writable.
> 
> 
> 
> Synopsis:
> 
>        file_utils::file_writable { file }
> 
| Type   | Parameter Name | Parameter Value | Description                                                                                                                       |
|-------:|:---------------|:---------------:|:----------------------------------------------------------------------------------------------------------------------------------|
|  param | `file`         |                 | The file to check if it can be written to                                                                                         |
| return |                |                 | 1 if the file exists and is writable or if the file does not exist and the parent directory is writable. Otherwise 0 is returned. |

### **file_utils::get_absolute_path**

> Convenience proc as a reminder that it is possible to use file normalize for this purpose.
> 
> 
> 
> Synopsis:
> 
>        file_utils::get_absolute_path { file }
> 
| Type   | Parameter Name | Parameter Value | Description                                    |
|-------:|:---------------|:---------------:|:-----------------------------------------------|
|  param | `file`         |                 | The file to get the absolute path for          |
| return |                |                 | The absolute path (output from file normalize) |

### **file_utils::get_checksum**

> Procedure to get the file checksum / hash.
> 
> The checksum command is configurable, see the CHECKSUM_CMD configuration item. Throws an error if the checksum could not be made.
> 
> 
> 
> Synopsis:
> 
>        file_utils::get_checksum { file }
> 
| Type   | Parameter Name | Parameter Value | Description                                                           |
|-------:|:---------------|:---------------:|:----------------------------------------------------------------------|
|  param | `file`         |                 | The file to retrieve the checksum for                                 |
| return |                |                 | The calculated checksum, or empty string if anything has gone astray. |

### **file_utils::get_exif_date**

> Attempt to get the EXIF date from a given file.
> 
> This proc depends on the jpeg package from tcllib for retrieving the EXIF information from JPEG files
> 
> 
> 
> Synopsis:
> 
>        file_utils::get_exif_date { file }
> 
| Type   | Parameter Name | Parameter Value | Description                                                                                                                                                                                   |
|-------:|:---------------|:---------------:|:----------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------|
|  param | `file`         |                 | The file to retrieve the EXIF information from                                                                                                                                                |
| return |                |                 | A list on the form <found> <time> where the former indicates whether the EXIF information was found and the latter is the time found (will be empty string if no EXIF information was found). |

### **file_utils::get_file_date_prefix**

> Attempts to retrieve a date prefix from a file.
> 
> The date prefix can be specified with the FILE_DATE_PREFIX_FORMAT configuration item.
> 
> 
> 
> Synopsis:
> 
>        file_utils::get_file_date_prefix { file match }
> 
| Type   | Parameter Name | Parameter Value | Description                                       |
|-------:|:---------------|:---------------:|:--------------------------------------------------|
|  param | `file`         |                 | The file to retrieve the date prefix from         |
|  param | `match`        |                 | The variable name to store the prefix in if found |
| return |                |                 | 1 if the file contained a prefix, 0 otherwise     |

### **file_utils::get_real_path**

> Get the real path to the file, i.e. with any links resolved.
> 
> This simulates by recursion the unix command line tool readlink -f <file>.
> 
> 
> 
> Synopsis:
> 
>        file_utils::get_real_path { file }
> 
| Type   | Parameter Name | Parameter Value | Description                                                                |
|-------:|:---------------|:---------------:|:---------------------------------------------------------------------------|
|  param | `file`         |                 | The file to get the real path for                                          |
| return |                |                 | The real path of the file (like absolute path, but with symlinks resolved) |

### **file_utils::human_readable_size**

> Convert bytes into a human readable size.
> 
> 
> For example:
>        
>           file_utils::human_readable_size 2202010
> 
> would return "2.1M"
> 
> 
> 
> Synopsis:
> 
>        file_utils::human_readable_size { bytes }
> 
| Type   | Parameter Name | Parameter Value | Description                                           |
|-------:|:---------------|:---------------:|:------------------------------------------------------|
|  param | `bytes`        |                 | Size in bytes to convert into human readable form     |
| return |                |                 | The size in human readable form,  e.g. 841K, 1.2M, 4G |

### **file_utils::is_empty**

> Checks whether a file or directory is empty.
> 
> 
> 
> Synopsis:
> 
>        file_utils::is_empty { file }
> 
| Type   | Parameter Name | Parameter Value | Description                                                                                                                                                                   |
|-------:|:---------------|:---------------:|:------------------------------------------------------------------------------------------------------------------------------------------------------------------------------|
|  param | `file`         |                 | The file to check if empty                                                                                                                                                    |
| return |                |                 | 1 if the file does not exist, if it is a normal file and it's size is zero, if the file is a directory that contains no files. In all other circumstances 0 will be returned. |

### **file_utils::load_array**

> Load an array from file.
> 
> 
> 
> Synopsis:
> 
>        file_utils::load_array { arr data_file }
> 
| Type   | Parameter Name | Parameter Value | Description                                          |
|-------:|:---------------|:---------------:|:-----------------------------------------------------|
|  param | `arr`          |                 | The name of the variable to load the array data into |
|  param | `data_file`    |                 | The file to load the array data from                 |
| return |                |                 | The array data in list form                          |

### **file_utils::move**

> This proc handles common move operations.
> 
> 
> The proc handles the following:
> 
>        
>           - not attempting to move the file to the same destination / folder
>           - not moving the file if another file with same name already exists at
>             destination
>           - not making any changes if performing a dry-run
>           - unified logging
> 
> 
> 
> Synopsis:
> 
>        file_utils::move { file dest }
> 
| Type   | Parameter Name | Parameter Value | Description                                           |
|-------:|:---------------|:---------------:|:------------------------------------------------------|
|  param | `file`         |                 | The file to move                                      |
|  param | `dest`         |                 | The destination file or directory to move the file to |
| return |                |                 | 1 if the file was moved, 0 otherwise                  |

### **file_utils::purge_empty_directories**

> This proc will go through a list of directories and remove any that are empty.
> 
> 
> 
> Synopsis:
> 
>        file_utils::purge_empty_directories { directories }
> 
| Type  | Parameter Name | Parameter Value | Description                  |
|------:|:---------------|:---------------:|:-----------------------------|
| param | `directories`  |                 | List of directories to purge |

### **file_utils::read_file**

> Convenience proc to read and return the content of a given file.
> 
> Error will be thrown if the file does not exist or the user has no permission to read the file.
> 
> 
> 
> Synopsis:
> 
>        file_utils::read_file { file }
> 
| Type   | Parameter Name | Parameter Value | Description                    |
|-------:|:---------------|:---------------:|:-------------------------------|
|  param | `file`         |                 | The file to read               |
| return |                |                 | The file content as plain text |

### **file_utils::recurse_directory**

> 
> Recurses a directory and returns two lists:
> 
>        
>           - a list of all subfolders
>           - a list of all files across all subfolders
> 
> 
> 
> Synopsis:
> 
>        file_utils::recurse_directory { directory {filters \*} }
> 
| Type   | Parameter Name | Parameter Value | Description                                                                                                                           |
|-------:|:---------------|:---------------:|:--------------------------------------------------------------------------------------------------------------------------------------|
|  param | `directory`    |                 | The directory to recurse                                                                                                              |
|  param | `filters`      |                 | Optional filters to only return particular files. Can be a list of glob patterns like {*.cfg *.tcl}, defaults to selecting all files. |
| return |                |                 | A list containing two lists, one containing all subfolders and one containing all files                                               |

### **file_utils::save_array**

> Save an array to file.
> 
> 
> 
> Synopsis:
> 
>        file_utils::save_array { arr data_file }
> 
| Type  | Parameter Name | Parameter Value | Description                                              |
|------:|:---------------|:---------------:|:---------------------------------------------------------|
| param | `arr`          |                 | The name of the variable to retrieve the array data from |
| param | `data_file`    |                 | The file to save the array data to                       |

### **file_utils::write_file**

> Convenience proc to write data to a given file.
> 
> Note that if the file already exists then the content will be overwritten.
> 
> 
> 
> Synopsis:
> 
>        file_utils::write_file { file content {mode "w"} }
> 
| Type  | Parameter Name | Parameter Value | Description                                                                                                                                            |
|------:|:---------------|:---------------:|:-------------------------------------------------------------------------------------------------------------------------------------------------------|
| param | `file`         |                 | The file to append to                                                                                                                                  |
| param | `content`      |                 | The content/text to append                                                                                                                             |
| param | `mode`         |                 | The mode to write to the file with, defaults to "w" which is to (over)write the file. An alternative is to pass in "a" in order to append to the file. |
|   see |                |                 | Also see [`file_utils::append_file`](https://bitbucket.org/bakkeby/tapp/wiki/API/file_utils#markdown-header-file_utilsappend_file)                     |
