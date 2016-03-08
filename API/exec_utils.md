TApp API ([_exec_utils.tcl_](https://bitbucket.org/bakkeby/tapp/src/master/exec_utils.tcl))

-----

Requires package:

   - [`tapp 1.0`](https://bitbucket.org/bakkeby/tapp/wiki/API/tapp)

Provides package:

   - `exec_utils 1.0`

-----

This execution package is intended as a wrapper around the internal Tcl exec proc addressing some common tasks:

  - Avoid execution pretending that the command executed fine if dry run is
    enabled
  - Avoid square brackes in the execution string from being interpreted as
    Tcl commands to be evaluated
  - Checking if the command being executed exists (verified by auto_execok)
  - Unified logging


| Type | Description                                     |
|-----:|:------------------------------------------------|
|  see | http://www.tcl.tk/man/tcl8.5/TclCmd/exec.htm    |
|  see | http://www.tcl.tk/man/tcl8.5/TclCmd/library.htm |

Available procs:

[TOC]

-----


### **exec_utils::execute**

> Attempts to execute a given command.
> 
> If an error occurs during the execution then this will be raised with the caller unless the -nocomplain flag is passed in.
> 
> If the --cmd is not passed in then any remaining arguments will be treated as the command to execute.
> 
> 
> Synopsis:
>        
>           exec_utils::execute ?-option ...? command
> 
> 
| Type   | Parameter Name     | Parameter Value | Description                                                                                                                             |
|-------:|:-------------------|:---------------:|:----------------------------------------------------------------------------------------------------------------------------------------|
|  param | `command`          |                 | The command to execute                                                                                                                  |
| option | `‑ignore_dry_run`  |                 | Option to ignore the dry‑run flag of the application and execute the command anyway.                                                    |
| option | `‑nocomplain`      |                 | Don't complain on errors                                                                                                                |
| option | `‑nolog`           |                 | Option to not log the output of the execution                                                                                           |
| option | `‑‑log_level`      |                 | Option to adjust the general log level used by this proc, defaults to INFO                                                              |
| option | `‑‑default`        |                 | The default value this proc should return when an error occurs executing the command and ‑‑nocomplain is used, defaults to empty string |
| option | `‑‑dry_run_output` |                 | A special default value that is returned when a dry‑run is performed, e.g. simulating a successful run of the command                   |
| option | `‑ignorestderr`    |                 | Stops the exec command from treating the output of messages to the pipeline's standard error channel as an error case                   |
| option | `‑stderrtostdin`   |                 | Capture standard error as part of the standard input                                                                                    |
| option | `‑keepnewline`     |                 | Retains a trailing newline in the pipeline's output. Normally a trailing newline will be deleted.                                       |
| return |                    |                 | The output of the command (if any)                                                                                                      |
