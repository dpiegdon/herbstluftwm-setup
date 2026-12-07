herbstluftwm setup
==================

One of the window managers I am currently using, and the configuration I use.
Including a setup script to install it on new machines.

Supposed to be checked out at ~/.herbstluftwm .


Notes
=====

Installation
------------

see ./setup.sh

Host-specific setup
-------------------

If `config/local.xsession` exists and is executable, `config/xsession` runs
it just before the window manager starts. It is executed, not sourced: it
cannot set environment variables for the session, and the login waits until
it returns (start long-running programs in the background). The file is
ignored by git.

Useful helper tools
-------------------

* xprop -- property displayer for X
* xwininfo -- window information utility for X
 - xwininfo -root -children
* xlsclients -- list client applications running on display
