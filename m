Subject: new code in libavc1394
From: Dan Dennedy <dan@dennedy.org>
Message-Id: <1036055197.9237.18.camel@kino.dennedy.org>
Mime-Version: 1.0
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Thu Oct 31 01:13:46 2002
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: linux1394-devel <linux1394-devel@lists.sourceforge.net>

I just submitted some new (exciting?) code into the libavc1394 cvs (on
sourceforge).
As a reminder, I recently announced libplug1394, an IEC 61883-1 plug
register implementation for hosting plugs as well as reading and setting
them (compare swap lock) for any node. This requires the new address
range mapping feature in Subversion for both ieee1394 and libraw1394.

Also, dependent on these new versions are some config rom manipulation
routines to librom1394. It includes an example program test/setrom.c.
You supply the image you get from libraw1394. It does not touch the bus
info block, and I don't know that it should. One can update the root
directory including the existing textual descriptors (simple ascii)
within their existing size constraint. One can add a unit directory
including the *addition* of textual descriptor. However, one can not
remove things yet; however an application could save an image of the
original rom to restore. This does not play well with other apps adding
their unit directories, but it's a start so I can...

I added some code to libavc1394 to support the authoring of target mode
applications in a clean manner. There is an example very heavily adapted
from a very old example Bonin Franck wrote called virtual_vcr. This is
so much changed that I named it avc_vcr, but I left him some credits in
the source. It implements a non-integrated Tape Recorder subunit. It is
not integrated with any sort of audio/video transmit/receive
functionality, and it never will be. It's just an example that displays
the received commands in the console, but it also provides status
responses to controllers in the form of transport status, timecode, etc.

Now onto integrating all of these functions into my digital disk
recorder app...





