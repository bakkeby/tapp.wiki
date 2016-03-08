TApp API ([_log.tcl_](https://bitbucket.org/bakkeby/tapp/src/master/log.tcl))

-----

Provides package:

   - `tapp_lib 1.0`

-----

Logging facility.

The default log settings unless specified in config are INFO logging to standard out.

Main features include:

  - Pre-init buffering which allows for log messages to be cached and then
    logged out when the log package initialises. This is useful for logging
    what happens during the boot sequence of the application prior to the
    package initialisation phase. For example it would allow the application
    to log out what log file it is attempting to write to. It also allows the
    developer to not worry about errors like "logging not initialised yet!".
  - Use the same logging mechanism to log to file and standard out. The
    benefit is that standard out logging is useful for interactive scripts,
    but less so if running the script as a cron job for example.
    Configuration or script initialisation parameters can disable standard
    out logging and redirect the normal output to the log file.
  - Log rotation. While the tapp package is intended for short lived scripts
    there is support for automatic log rotation should this be needed.

Note that most log configuration settings, such as forcing printing to standard out and/or enabling debug logging can normally be overridden by command line arguments to the application. Try passing in both ‑‑help and ‑‑more to the application for available parameters.

The format of the log file output is currently not configurable, but may be addressed if there is any general interest in being able to customise this further.

The general format of the log output looks something like this where multi-line log messages are logged as individual lines:

        <timestamp> <level> ?<prefix>? ?<proc>? <sep> <msg_line1>
        <timestamp> <level> ?<prefix>?                <msg_line2>
        ...
        <timestamp> <level> ?<prefix>?                <msg_lineN>


| Type | Parameter Name            | Description                                                                                                                                                                                                                                                                                                |
|-----:|:--------------------------|:-----------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------|
|  cfg | LOG_FILE                  | The log file name, can be set to stdout or stderr if needed.                                                                                                                                                                                                                                               |
|  cfg | LOG_DIR                   | The directory where log files are stored, if the directory does not already exist then it will be automatically created                                                                                                                                                                                    |
|  cfg | LOG_LEVEL                 | The log level the application logs at. Available log levels are: TRACE, DEV, DEBUG, INFO, ERROR, FATAL, STDOUT (log to standard out instead of log file), STDERR and MUTE which disables all logging (unless the application actually logs at MUTE level, which would be uncommon).                        |
|  cfg | LOG_TIME_FORMAT           | Allows the date format used for the log line time stamp to be specified. Defaults to "%Y.%m.%d %H:%M:%S". See http://www.tcl.tk/man/tcl8.5/TclCmd/clock.htm for available formatting groups.                                                                                                               |
|  cfg | LOG_PREFIX                | Allows for a specific prefix to be added to the log line. This can be particularly useful when multiple scripts are logging to the same log file. An example of this would be a script that runs another script and we want the log output for both to be written to the log file of the main application. |
|  cfg | LOG_PROC_PREFIX           | Adds the name of the proc doing the logging as a prefix on each log line.                                                                                                                                                                                                                                  |
|  cfg | LOG_SEPARATOR             | Defines the character(s) that separates the log prefix string from the log message. Defaults to double angle brackets (>>).                                                                                                                                                                                |
|  cfg | LOG_DISABLE_STD_STREAMS   | Disables logging to standard streams. With this turned on any logging to STDERR or STDOUT levels will be redirected to the log file instead. This can be useful for scripts that run as a cron job.                                                                                                        |
|  cfg | LOG_AUTO_WRAP_STD_STREAMS | Ensures that the what is logged to standard output streams are wrapped based on whole words instead of the default wrapping provided by the terminal. Enabled by default. Try to disable if output formatting issues occur.                                                                                |
|  cfg | LOG_ROTATION              | Log rotation for long running applications. Available options: yearly, monthly, daily, hourly, minutely, secondly and none. The daily and hourly log rotation options are the only ones that are recommendable. The secondly log rotation is primarily only for test purposes. Defaults to "none".         |
|  cfg | VERBOSE                   | Enables verbose output which is a special log level that prints to standard out, but only if verbose logging is enabled)                                                                                                                                                                                   |
|  see |                           | [`text_utils::wrap_text`](https://bitbucket.org/bakkeby/tapp/wiki/API/text_utils#markdown-header-text_utilswrap_text) for information on how the auto wrapping works                                                                                                                                       |

Available procs:

[TOC]

-----


### **tapp_log::close_log**

> This will close the log file.
> 
> 
> Synopsis:
> 
>        tapp_log::close_log {}
> 

### **tapp_log::get_next_log_rotation_time**

> Date/time utility to get the next whole hour or day relative to current time.
> 
> 
> For example if the time is now 14:32:19 then:
>        
>           - the next hour will be 15:00:00
>           - the next minute will be 14:33:00
>           - the next second will be 14:32:20
> 
> 
> 
> Synopsis:
> 
>        tapp_log::get_next_log_rotation_time { interval {time {}} }
> 
| Type   | Parameter Name | Parameter Value | Description                                                                          |
|-------:|:---------------|:---------------:|:-------------------------------------------------------------------------------------|
|  param | `interval`     |                 | The next interval to retrieve, can be one of year, month, day, hour, minute, second. |
|  param | `time`         |                 | The base time, will default to current time if not provided                          |
| return |                |                 | The relative time in seconds                                                         |

### **tapp_log::init**

> Initialise the log package and open a log file for writing.
> 
> 
> 
> Synopsis:
> 
>        tapp_log::init { { options {} } }
> 
| Type  | Parameter Name | Parameter Value | Description                                                                                                                                                                   |
|------:|:---------------|:---------------:|:------------------------------------------------------------------------------------------------------------------------------------------------------------------------------|
| param | `options`      |                 | Key value pairs of log options. Generally this should not be necessary to pass in unless the application specifically needs to override log configuration set in config file. |

### **tapp_log::log**

> Log a message at a given log level.
> 
> 
> 
> Synopsis:
> 
>        tapp_log::log { log_level log_msg }
> 
| Type  | Parameter Name | Parameter Value | Description                                                                                                            |
|------:|:---------------|:---------------:|:-----------------------------------------------------------------------------------------------------------------------|
| param | `log_level`    |                 | The log level to log the message at                                                                                    |
| param | `log_msg`      |                 | The message that is to be logged. Variables will be substituted prior to being logged out if the log level is enabled. |

### **tapp_log::log_level_enabled**

> Check if a given log level is enabled or not.
> 
> 
> 
> Synopsis:
> 
>        tapp_log::log_level_enabled { log_level }
> 
| Type   | Parameter Name | Parameter Value | Description                                |
|-------:|:---------------|:---------------:|:-------------------------------------------|
|  param | `log_level`    |                 | The log level to check if it is enabled    |
| return |                |                 | 1 if the log level is enabled, 0 otherwise |

### **tapp_log::log_vars**

> Debugging utility to log the values of variables at a given point in a procedure.
> 
> 
> 
> Synopsis:
> 
>        tapp_log::log_vars { { log {vars locals} } { log_level DEBUG } { ignore {} } }
> 
| Type  | Parameter Name | Parameter Value | Description                                                                                                                                                       |
|------:|:---------------|:---------------:|:------------------------------------------------------------------------------------------------------------------------------------------------------------------|
| param | `log`          |                 | List of what to log, either "vars", "locals" or both. The former logs all globally visible variables while the latter logs all local variables. Defaults to both. |
| param | `log_level`    |                 | The log level to log the variables at, defaults to logging at DEBUG level.                                                                                        |
| param | `ignore`       |                 | List of variable names to ignore, used to skip logging of variables that may contain sensitive information                                                        |

### **tapp_log::reset**

> This will close the log file and re-initialise the log package.
> 
> 
> Synopsis:
> 
>        tapp_log::reset {}
> 
