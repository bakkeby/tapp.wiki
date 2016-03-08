TApp API ([_tapp.tcl_](https://bitbucket.org/bakkeby/tapp/src/master/tapp.tcl))

-----

Requires packages:

   - [`opt 1.0`](https://bitbucket.org/bakkeby/tapp/wiki/API/opt)
   - `tapp_lib 1.0`

Provides package:

   - `tapp 1.0`

-----

This is a wrapper package that is responsible for importing the various tapp_lib packages into the global namespace.

The package also tries to determine the console width by executing the core linux utility "tty" if it is present. If successfully determined then the configuration item CONSOLE_WIDTH is updated to reflect this.

This package also provides a rather powerful trace logging functionality. If the parameter --trace is passed in to the application then all procs created after package tapp has been loaded will be replaced by a wrapper function that logs out the parameters to the proc being called and what the returned output is. Be warned that this will produce massive amounts of log output and be very costly performance wise.


| Type | Description                                                            |
|-----:|:-----------------------------------------------------------------------|
|  see | [`cfg_utils`](https://bitbucket.org/bakkeby/tapp/wiki/API/cfg)         |
|  see | [`tapp_log`](https://bitbucket.org/bakkeby/tapp/wiki/API/log)          |
|  see | [`file_utils`](https://bitbucket.org/bakkeby/tapp/wiki/API/file_utils) |
|  see | [`text_utils`](https://bitbucket.org/bakkeby/tapp/wiki/API/text_utils) |
|  see | [`tapp_lang`](https://bitbucket.org/bakkeby/tapp/wiki/API/lang)        |
|  see | [`arg_utils`](https://bitbucket.org/bakkeby/tapp/wiki/API/args)        |
|  see | [`opt`](https://bitbucket.org/bakkeby/tapp/wiki/API/opt)               |
