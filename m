From: Ben Collins <bcollins@debian.org>
Subject: Re: Fw: [Bug 2146] New: ieee1394 and/or kernel interface for hotplug is broken in mm-sources
Message-ID: <20040220141220.GA528@phunnypharm.org>
References: <20040220121940.GA17471@cse.unsw.EDU.AU>
Mime-Version: 1.0
In-Reply-To: <20040220121940.GA17471@cse.unsw.EDU.AU>
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Fri Feb 20 06:35:02 2004
Content-Type: text/plain; charset=us-ascii
Content-Transfer-Encoding: 8bit
Content-Disposition: inline
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Darren Williams <dsw@gelato.unsw.edu.au>
Cc: IEEE 1394 <linux1394-devel@lists.sourceforge.net>

> So this means for the iPod to be detached correctly
> some message needs to be sent to it so it knows that
> is is safe to be removed, generally the iPod show a
> tick when this event occurs. On older 2.4 kernels
> unloading the sbp2 module was enough to trigger this.

Unloading the module shouldn't cause a lockup. Enable spinlock debug to
see if you can get some message about a race condition (I think there's
one present) that's causing a deadlock.

Also, in the latest code there is a file for each device called
/sys/bus/ieee1394/devices/<guid-ud>/ignore_driver.

If you do:

echo 1 > /sys/bus/ieee1394/devices/<guid-ud>/ignore_driver

It will detach sbp2 from that device, making it easier to remove safely.
You will have to echo a 0 back to the file so that it will login in
again.

-- 
Debian     - http://www.debian.org/
Linux 1394 - http://www.linux1394.org/
Subversion - http://subversion.tigris.org/
WatchGuard - http://www.watchguard.com/



