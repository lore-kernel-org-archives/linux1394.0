From: Darren Williams <dsw@gelato.unsw.edu.au>
Subject: Re: Fw: [Bug 2146] New: ieee1394 and/or kernel interface for hotplug is broken in mm-sources
Message-ID: <20040220121940.GA17471@cse.unsw.EDU.AU>
Mime-Version: 1.0
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Fri Feb 20 04:26:05 2004
Content-Type: text/plain; charset=us-ascii
Content-Transfer-Encoding: 8bit
Content-Disposition: inline
List-Id: <linux1394-devel.lists.sourceforge.net>
To: IEEE 1394 <linux1394-devel@lists.sourceforge.net>

Tested 2.6.3-mm2 today with relative success.
Able to hotplug iPod then
mount
unmount
remove iPod from firewire connector

attach iPod to firewire
mount
unmount
remove iPod

Did this a few times, however if I 
rmmod sbp2 
to safely remove iPod then system completely
locks with no oops to report.

I remember reading a thread on lkml about removing
modules and that it was not really something that
should be done other than when debugging, others 
may have a better idea.

So this means for the iPod to be detached correctly
some message needs to be sent to it so it knows that
is is safe to be removed, generally the iPod show a
tick when this event occurs. On older 2.4 kernels
unloading the sbp2 module was enough to trigger this.


Darren


On Thu, 19 Feb 2004, Andrew Morton wrote:

> 
> Some problems with the new 1394 code?
> 
> Begin forwarded message:
> 
> Date: Thu, 19 Feb 2004 07:41:42 -0800
> From: bugme-daemon@osdl.org
> To: akpm@digeo.com
> Subject: [Bug 2146] New: ieee1394 and/or kernel interface for hotplug is broken in mm-sources
> 
> 
> http://bugme.osdl.org/show_bug.cgi?id=2146
> 
>            Summary: ieee1394 and/or kernel interface for hotplug is broken
>                     in mm-sources
>     Kernel Version: 2.6.x
>             Status: NEW
>           Severity: high
>              Owner: akpm@digeo.com
>          Submitter: dale_d@telusplanet.net
> 
> 
> Distribution:Gentoo
> Hardware Environment:Pentium 4
> Software Environment:
> Problem Description:Firewire is broken in mm-sources
> 
> Steps to reproduce:
> 1 plug in iPod
> 2 modprobe ohci1394
> 3 modprobe sbp2
> ( /dev/sda1 and /dev/sda2 get created at this point )
> 4 mount the iPod (/dev/sda2)
> 5 umount the iPod (/dev/sda2)
> 6 rmmod sbp2
> 7 rmmod ohci1394
> 8 repeat steps 2 and 3
> ( /dev/sdas1 and /dev/sda2 DO NOT Get created at this point )
> 9 rmmod sbp2
> 10 rmmod ohci1394
> (system either errors or freezes at this point)
> 
> Please let me know what other information you require to fix this.  I'd really
> like to run the mm-sources but I can't with the firewire in the state it is in.
>    The firewire works perfectly in regualr 2.6.x kernels.
> 
> ------- You are receiving this mail because: -------
> You are the assignee for the bug, or are watching the assignee.
> 
> 
> -------------------------------------------------------
> SF.Net is sponsored by: Speed Start Your Linux Apps Now.
> Build and deploy apps & Web services for Linux with
> a free DVD software kit from IBM. Click Now!
> http://ads.osdn.com/?ad_id=1356&alloc_id=3438&op=click
> _______________________________________________
> mailing list linux1394-devel@lists.sourceforge.net
> https://lists.sourceforge.net/lists/listinfo/linux1394-devel
--------------------------------------------------
Darren Williams <dsw AT gelato.unsw.edu.au>
Gelato@UNSW <www.gelato.unsw.edu.au>
--------------------------------------------------



