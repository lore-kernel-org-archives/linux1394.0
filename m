From: Dan Christian <Daniel.A.Christian@NASA.gov>
Reply-To: Daniel.A.Christian@NASA.gov
Subject: Re: clean up on crash broken
References: <200304151031.29711.Daniel.A.Christian@NASA.gov> <20030415175321.GD16706@phunnypharm.org>
In-Reply-To: <20030415175321.GD16706@phunnypharm.org>
MIME-Version: 1.0
Message-Id: <200304151230.14002.Daniel.A.Christian@NASA.gov>
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Tue Apr 15 12:31:26 2003
Content-Type: text/plain;
  charset="iso-8859-1"
Content-Transfer-Encoding: 8bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Ben Collins <bcollins@debian.org>
Cc: linux1394-devel@lists.sourceforge.net

On Tuesday 15 April 2003 10:53, Ben Collins wrote:
> On Tue, Apr 15, 2003 at 10:31:29AM -0700, Dan Christian wrote:
> > I'm monitoring one of two cameras using coriander (using the
> > video1394 driver).  After an application crash, I can't restart
> > coriander (VIDEO1394_LISTEN_CHANNEL ioctl failed!) and I can no
> > longer remove the video1394, ohci1394, or ieee139 kernel modules. 
> > Unplugging all 1394 devices doesn't help.  The error I get is:
>
> Did you get anything in the kernel logs?

This may be a bit interesting.  I had the cameras plugged in at boot.  I 
loaded the drivers like this:

insmod ieee1394 && insmod ohci1394 attempt_root=1 \
 && insmod raw1394 && insmod video1394


I went to unload the drivers (having never run an application), like 
this:

[root@rudi dac]# rmmod video1394 raw1394 ohci1394 ieee1394
Segmentation fault
[root@rudi dac]# lsmod | grep 1394
ohci1394                   0   0  (deleted)
ieee1394               60652   0  [ohci1394]
[root@rudi dac]# rmmod ohci1394 ieee1394
rmmod: module ohci1394 is not loaded
ieee1394: Device or resource busy


The dmesg log from unloading the drivers looks like this:
video1394: Removed video1394 module
ieee1394: NodeMgr: Exiting thread for <NULL>
ieee1394: Device removed: Node[00:1023]  GUID[00d0f540030004c9]  
[Unknown]
Unable to handle kernel paging request at virtual address f89c48cc
 printing eip:
f89a8cfc
*pde = 019d6067
*pte = 00000000
Oops: 0000
CPU:    0
EIP:    0010:[<f89a8cfc>]    Not tainted
...

So, it's not a actually problem of cleaning up after a failed 
application.

-Dan



