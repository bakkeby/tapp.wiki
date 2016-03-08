# The **TApp** application framework

TApp, short for **T**cl **App**lication, is a collection of libraries written in Tcl that has become the framework I tend to use when I need to knock up command line scripts for my personal needs.

-----

#### Key features include:

   - unified logging
   - flexible configuration
   - handling of command line arguments
   - various debugging options
   - a few language additions
   - file handling utilities
   - dry-run option
   - cross-platform support

-----

#### How do I use it?

Refer to the [examples](Examples) page for an introduction.

I will be releasing a few scripts that can be used as a reference as well.

#### Why should I use it?

There is no specific reason why you should use this framework, but you can if you want.

The primary reason for releasing this as open source is that other projects that I will be releasing depend on this framework.

#### Is it stable?

Should be. It's been maturing for well over two years. I tend to refactor problem areas sooner rather than later, but if there are going to be any significant API changes then I shall try to make this known.

#### How does functionality "x" work?

If it is not clear from the [examples](Examples) page or the API then let me know and I'll try to clarify it.

#### I made a really cool app with this framework!

Good for you! I would appreciate any feedback or references to interesting projects if you care to share.

-----

#### Package API:


- [csv_utils](API/csv)
- [exec_utils](API/exec_utils)
- [notifications](API/notifications)
- [resume](API/resume)
- [tapp](API/tapp)
	- [cfg](API/cfg)
	- [log](API/log)
	- [lang](API/lang)
	- [arg_utils](API/args)
	- [file_utils](API/file_utils)
	- [opt](API/opt)
		- [array preset](API/opt_array)
		- [list preset](API/opt_list)
	- [text_utils](API/text_utils)
- [table_utils](API/table_utils)


-----

#### License

   - Simplified BSD License/FreeBSD License (GPL-compatible free software license)

-----

#### Dependencies:

   - [Tcl8.5](https://www.tcl.tk/)
   - [tcllib](http://tcllib.sourceforge.net/)
