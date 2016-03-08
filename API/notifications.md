TApp API ([_notifications.tcl_](https://bitbucket.org/bakkeby/tapp/src/master/notifications.tcl))

-----

Requires package:

   - `tapp_lib 1.0`

Provides package:

   - `notifications 1.0`

-----

This package is intended as a wrapper for common message logic, such as for example desktop notifications.

If dbus-tcl is installed then that will be the preferred method for sending notifications, but will need to be enabled via configuration. If it is not installed then the application "notify-send" will be used instead.

For Windows Growl integration has been done, depends on growlnotify.exe (command line script).

Mac notifications has not yet been implemented, but contributions are most welcome.


| Type | Parameter Name      | Description                                                                                                                                                                                                                                                                                                                                          |
|-----:|:--------------------|:-----------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------|
|  cfg | DBUS_NOTIFICATION   | Enable dbus notification, defaults to disabled                                                                                                                                                                                                                                                                                                       |
|  cfg | ENV_DISPLAY_VAL     | On unix systems this config sets the DISPLAY environment variable if not already set (it does not override it). The main purpose of this is to enable desktop [`notifications`](https://bitbucket.org/bakkeby/tapp/wiki/API/notifications) for non-session processes such as cron jobs for example. Defaults to ":0" (display 0, i.e. main display). |
|  cfg | NOTIFY_LENGTH_LIMIT | Very long messages can cause various issues with the front end, such as display freezing / hanging and/or performance issues. Because of this a default limit of 2000 characters has been set on the message payload, but this can be overridden by changing this configuration item.                                                                |
|  see |                     | http://dbus-tcl.sourceforge.net/                                                                                                                                                                                                                                                                                                                     |
|  see |                     | http://ss64.com/bash/notify-send.html                                                                                                                                                                                                                                                                                                                |
|  see |                     | http://www.growlforwindows.com/gfw/help/growlnotify.aspx                                                                                                                                                                                                                                                                                             |

Available procs:

[TOC]

-----


### **notifications::notify**

> Send desktop notification message.
> 
> 
> 
> Synopsis:
> 
>        notifications::notify { icon subject body application }
> 
| Type  | Parameter Name | Parameter Value | Description                                                                                                                                                                                                                                                           |
|------:|:---------------|:---------------:|:----------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------|
| param | `icon`         |                 | The icon representing the alert or the application sending the notification                                                                                                                                                                                           |
| param | `subject`      |                 | Short description for the title of the notification                                                                                                                                                                                                                   |
| param | `body`         |                 | The notification message content, the following formats should be supported: <b>...</b>                (bold), <i>...</i>                (italic), <u>...</u>                (underline), <a href="...">...</a>     (hyperlink), <img src="..." alt="..."/>  (image)  |
| param | `application`  |                 | The application sending the message                                                                                                                                                                                                                                   |
