#!/usr/bin/tclsh

# Assuming TApp exists in a subdirectory called "tapp", if TApp is installed
# within the Tcl path (/usr/share/tcltk/ for example) then the lappend should
# not be necessary.
lappend ::auto_path tapp

package require tapp 1.0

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
proc init {} {

	param register -e --example\
		--config FUNC_EXAMPLE\
		--log {Enabled use of example functionality}\
		--comment {enable functionality with the --example parameter}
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
	arg_utils::separate_file_args $remaining_args unknown_args files dirs

	if {[llength $files] > 0} {
		process_files [concat $files $dirs]
	} else {
		log INFO {No files to process}
	}
}

if {[info exists argv]} {
	init
	main $argv
}