From: Dan Christian <Daniel.A.Christian@NASA.gov>
Reply-To: Daniel.A.Christian@NASA.gov
Subject: Re: clean up on crash broken
References: <200304151031.29711.Daniel.A.Christian@NASA.gov> <20030415175321.GD16706@phunnypharm.org>
In-Reply-To: <20030415175321.GD16706@phunnypharm.org>
MIME-Version: 1.0
Message-Id: <200304151133.30648.Daniel.A.Christian@NASA.gov>
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Tue Apr 15 11:34:10 2003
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

I was afraid someone would ask me that.  I have "excessive debugging" 
on, so there is a zillion things in the log.

I'm trying to reproduce it.  This time the driver was loaded before the 
cameras were plugged in.  Coriander didn't crash, but it didn't display 
anything, either.  I can send the dmesg listing from (attempted) 
startup if you want (285 lines).

I tried to reload the drivers, but rmmod produced this interesting 
result:
rmmod video1394 raw1394 ohci1394 ieee1394
Segmentation fault

Trying again:
rmmod ohci1394 ieee1394
rmmod: module ohci1394 is not loaded
ieee1394: Device or resource busy

Note that ohci1394 appears to be loaded:
lsmod | grep 1394
ohci1394                   0   0  (deleted)
ieee1394               60652   0  [ohci1394]

Here is the dmesg output from attempting to unload the drivers:
dmesg
video1394: Removed video1394 module
ieee1394: NodeMgr: Exiting thread for <NULL>
ieee1394: Host removed: Node[01:1023]  GUID[00d0f520088088a7]  [Linux 
OHCI-1394]ieee1394: Device removed: Node[00:1023]  
GUID[00d0f54002000dd2]  [Unknown]
Unable to handle kernel paging request at virtual address f89c48cc
 printing eip:
f89a8cfc
*pde = 019d6067
*pte = 00000000
Oops: 0000
CPU:    0
EIP:    0010:[<f89a8cfc>]    Not tainted
EFLAGS: 00010086
...

My modprobe is version 2.4.18.

-Dan



