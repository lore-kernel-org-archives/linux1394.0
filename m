Message-ID: <44BC1E99.9050109@key.net>
Date: Mon, 17 Jul 2006 16:34:49 -0700
From: Russel Hill <rhill@key.net>
MIME-Version: 1.0
Subject: hotplug vs uevent in 2.6.17 kernel
Content-Type: text/plain;
	charset="UTF-8"
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: linux1394-devel@lists.sourceforge.net

I am trying to compile the 2.6.17.3 source tree with ieee1394 svn 
version 1334. Compiling gives me the following errors:

drivers/ieee1394/nodemgr.c:165: error: unknown field 'hotplug' specified 
in initializer
drivers/ieee1394/nodemgr.c:165: warning: initialization from 
incompatible pointer type
drivers/ieee1394/nodemgr.c: In function 'nodemgr_suspend_ne':
drivers/ieee1394/nodemgr.c:1295: error: too many arguments to function 
'ud->device.driver->suspend'
drivers/ieee1394/nodemgr.c: In function  'nodemgr_resume_ne':
drivers/ieee1394/nodemgr.c:1318: error: too many arguments to function 
'ud->device.driver->resume'

A quick search brings up various references to a switch from hotplug to 
uevent in the 2.6.16 kernel. Is the ieee1394 svn NOT up to date with the 
2.6.17 kernel? If not, is there a patch available?

Or, ... is this my own ignorance and I've done something stupid? 
(wouldn't be the first time) If this is the case, could someone give me 
a nudge in the right direction?

Thanks,
Russel Hill

-----------------------------------------
DISCLAIMER: This email is bound by the terms and conditions
described at
http://www.key.net/disclaimer.htm




