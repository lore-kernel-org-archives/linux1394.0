From: t-stop@gmx.de
MIME-Version: 1.0
Subject: User Space Problem
Message-ID: <16610.1082480226@www51.gmx.net>
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Tue Apr 20 09:58:08 2004
Content-Type: text/plain; charset="us-ascii"
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: linux1394-devel@lists.sourceforge.net

Hi List.

I still use a snapshot from last August od the ieee1394 subsystem and the
corresponding libraw version. Everything works superior, but when I try to
use the raw1394 device from an user account it fails :( I did chmod 666 to
the device file and i changed the inode to 172. 
Actually the user got all right to call this device, but my error handler
says the rawlib handle isn't valid :( That means it is NULL.

Thanx you in advance.
Matthias

PS.: Does somebody know what changed between August 2003 till September
2003? I got the new Suse 9 with a precompiled IEEE1394 subsystem from
september 2003 and my application doesn't work with it. I only use ARM and
asynchronous read/write.




