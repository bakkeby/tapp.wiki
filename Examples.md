Here is a very basic example of a TApp script and how to use it.

Features covered:

   - loading configuration from file (example.cfg)
   - help section with custom argument information
   - custom parameter handling (the --examples parameter)
   - basic logging
   - separation of file and application parameters
   - processing of file arguments
   - custom configuration

The script in itself doesn't actually do anything, it just pretends to process files and refuses to do anything unless the specific "example" functionality is enabled.

-----

[TOC]

-----

#### File [example.tcl](example.tcl)
```
#!tcl

#!/usr/bin/tclsh

# Assuming TApp exists in a subdirectory called "tapp", if TApp is installed
# within the Tcl path (/usr/share/tcltk/ for example) then the lappend should
# not be necessary.
lappend ::auto_path tapp

package require tapp 1.0
package require arg_utils 1.0

# This will load example.cfg config file
cfg file example.cfg

# Custom help section, note how the %args% value is a placeholder for the
# arguments section.
cfg set HELP \
{Usage: example [OPTION]... [FILE]...

Optional arguments:
%args%
}

cfg lappend ARGS \
	{-e --example}          {enable functionality with the --example parameter}\
	{-d --dry-run}          {pretend to do the job, but don't make any changes}\
	{-h --help}             {display this help}

proc process_files { list_of_files } {

	if {![cfg enabled FUNC_EXAMPLE]} {
		log STDOUT {Example functionality not enabled, bailing.}
		return
	}

	foreach file $list_of_files {
		log STDOUT {Processing file $file}
	}
}

# Custom parameter handling
proc parse_app_args { arguments } {

	foreach arg $arguments {
		switch -regexp -- $arg {
		{^--?e(xample)?$} {
			cfg set FUNC_EXAMPLE 1
			log DEBUG {Enabled use of example functionality}
		}
		default {}
		}
	}
}

proc main { argv } {
	if {[llength $argv] == 0} {
		lappend argv --help
	}

	# This will parse any general TApp parameters and return the remaining
	# arguments (that are not relevant for TApp)
	param parse $argv remaining_args
	
	# Divide the remaining arguments into files, directories, and non-files
	# (i.e. application arguments)
	arg_utils::separate_file_args $remaining_args app_args files dirs

	tapp_log::init

	if {[llength $files] > 0} {
		process_files [concat $files $dirs]
	} else {
		log INFO {No files to process}
	}
}

main $argv

```

-----

#### File [example.cfg](example.cfg)
```
#!tcl
LOG_DIR = .
# If no log file is defined then TApp will default to log to standard out
LOG_FILE = %Y-%m-%d_%H.example.log
LOG_LEVEL = DEBUG
```
-----

# Running the script

#### Bringing up help section

```
$ ./example.tcl --help
Usage: example [OPTION]... [FILE]...

Optional arguments:
  -e, --example              enable functionality with the --example parameter
  -d, --dry-run              pretend to do the job, but don't make any changes
  -h, --help                 display this help

```

#### Passing a file to the script

```
$ ./example.tcl somefile.txt
Example functionality not enabled, bailing.

```

#### Enabling functionality with additional parameters
```
$ ./example.tcl --example somefile.txt
Processing file somefile.txt

```

#### Script generates a log file for inspection
```
$ cat 2014-03-14_19.example.log
2014.03.14 19:13:06 DEBUG >> Loading config file /path/to/example.cfg
2014.03.14 19:13:06 DEBUG >> Parsing default arguments (--example somefile.txt)
2014.03.14 19:13:06 DEBUG >> Enabled use of example functionality

```

#### Exploring what more TApp has to offer

```
$ ./example.tcl --help --more                                                                                                                          8h50m [master]
Usage: example [OPTION]... [FILE]...

Optional arguments:
  -d, --dry-run              pretend to do the job, but don't make any changes
  -h, --help                 display this help
  -e, --example              enable functionality with the --example parameter
  -v, --verbose              enable verbose output
      --more                 show more output, further dashes (e.g. ---more) show additional output (for applications where applicable)
      --stderr               set log file to standard err
      --stdout               set log file to standard out
      --cappend <cfg>=val    append a value to a specific configuration item
      --clappend <cfg>=val   list append a value to a specific configuration item
  -c, --config               specify the configuration file to load
      --cset <cfg>=1         override a specific configuration item
      --show-config ?<cfg>?  dump configuration items currently set; accepts multiple glob patterns as arguments which can be used to pull out individual config
                             items, defaults to listing all configuration items
      --trace_cmd=<cmd>      enable tracing of when a given procedure is entered and left
      --trace_var=<var>      enable tracing of when a given variable is set and read
      --assert               enable assert statements 
      --no_assert            disable assert statements 
      --dest=<dir>           set destination for scripts where this is relevant
      --<log level>          enable logging at a specific log level:
                             trace, dev, debug, info, warn, error, fatal, mute
      --log-dir=<dir>        override directory to log to
      --log_disable_stdout   disable logging to standard out (refers to stdout log statements)
      --log_enable_stdout    enable logging to standard out (refers to stdout log statements)
      --log-file=<file>      override file to log to
      --log-prefix=<text>    specify a log prefix, for cross-script calls
      --log-proc             also output the Tcl procedure doing the logging


```

#### Enabling dry-run and debug logging to standard out

```
$ ./example.tcl --stdout --debug --dry-run --example somefile.txt
2014.03.14 19:19:23 DEBUG >> Loading config file /home/sbakkeby/Dropbox/Projects/tapp_wiki/example.cfg
2014.03.14 19:19:23 DEBUG >> Parsing default arguments (--stdout --debug --dry-run --example somefile.txt)
2014.03.14 19:19:23 DEBUG >> Setting log file to stream
2014.03.14 19:19:23 DEBUG >> Enabled debug logging
2014.03.14 19:19:23 DEBUG >> Enabled dry-run
2014.03.14 19:19:23 DEBUG >> Enabled use of example functionality
Processing file somefile.txt

```

#### Dumping what configuration the script is actually running with

```
$ ./example.tcl --show-config
ARGS = {...}
CONSOLE_WIDTH = 130
HELP = {...}
LOG_DIR = .
LOG_FILE = %Y-%m-%d_%H.example.log
LOG_LEVEL = DEBUG
MOREARGS = {...}

```

#### Example of overriding a configuration item from the command line

```
$ ./example.tcl --cset FUNC_EXAMPLE=1 somefile.txt
Processing file somefile.txt

```

#### Doing a trace debug run

```
$ ./example.tcl --stdout --trace --example somefile.txt
2014.03.14 19:21:20 DEV >> Loaded tapp
2014.03.14 19:21:20 DEBUG >> Loading config file /home/sbakkeby/Dropbox/Projects/tapp_wiki/example.cfg
2014.03.14 19:21:20 TRACE >>    |--> main ({--stdout --trace --example somefile.txt})
2014.03.14 19:21:20 TRACE >>       |--> arg_utils::parse_default_args ({--stdout --trace --example somefile.txt} remaining_args)
2014.03.14 19:21:20 TRACE >>          |--> arg_utils::join_args ({--stdout --trace --example somefile.txt} {
2014.03.14 19:21:20 TRACE    		{^-c$} {^-+cset$} {^-+cappend$} {^-+clappend$}
2014.03.14 19:21:20 TRACE    	})
2014.03.14 19:21:20 TRACE >>          |<-- arg_utils::join_args (--stdout --trace --example somefile.txt)
2014.03.14 19:21:20 TRACE >>          |--> arg_utils::prioritise_args ({--stdout --trace --example somefile.txt} {
2014.03.14 19:21:20 TRACE    		{^-+more$}
2014.03.14 19:21:20 TRACE    	})
2014.03.14 19:21:20 TRACE >>          |<-- arg_utils::prioritise_args (--stdout --trace --example somefile.txt)
2014.03.14 19:21:20 DEBUG >> Parsing default arguments (--stdout --trace --example somefile.txt)
2014.03.14 19:21:20 DEBUG >> Setting log file to stream
2014.03.14 19:21:20 DEBUG >> Enabled trace logging
2014.03.14 19:21:20 TRACE >>       |<-- arg_utils::parse_default_args (--example somefile.txt)
2014.03.14 19:21:20 TRACE >>       |--> arg_utils::separate_file_args ({--example somefile.txt} app_args files dirs)
2014.03.14 19:21:20 TRACE >>       |<-- arg_utils::separate_file_args
2014.03.14 19:21:20 TRACE >>       |--> parse_app_args (--example)
2014.03.14 19:21:20 DEBUG >> Enabled use of example functionality
2014.03.14 19:21:20 TRACE >>       |<-- parse_app_args
2014.03.14 19:21:20 TRACE >>       |--> process_files (somefile.txt)
Processing file somefile.txt
2014.03.14 19:21:20 TRACE >>       |<-- process_files
2014.03.14 19:21:20 TRACE >>    |<-- main

```