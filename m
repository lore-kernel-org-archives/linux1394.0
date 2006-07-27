Subject: Re: SBP2 and login control
From: Ben Collins <bcollins@ubuntu.com>
In-Reply-To: <Pine.LNX.4.64.0607251833270.1168@ultros>
References: <Pine.LNX.4.64.0607251833270.1168@ultros>
Date: Wed, 26 Jul 2006 20:35:12 -0400
Message-Id: <1153960512.5811.329.camel@grayson>
Mime-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: David Lloyd <dmlloyd@flurg.com>
Cc: linux1394-devel@lists.sourceforge.net, Ben Collins <bcollins@debian.org>

On Tue, 2006-07-25 at 18:47 -0500, David Lloyd wrote:
> It would be really, really nice if sbp2 could work in the following way:

You can probably already do this with some udev magic. Using the sysfs
attributes that we already export, you can detach the driver, keep the
GUID, and use it later to "reattach" the driver and thus mount the
device.

Doing anything else special in the driver is probably a bad idea
(especially since this can all be done from userspace).

> 1) sbp2 module is loaded at bootup
> 
> 2) I plug in my iPod
> 
> 3) sbp2 detects that an sbp2-capable thingy was plugged in, and generates
>     some hotplug+udev magic to create a device node specifically to control
>     the sbp2 login/logout process, and any other dank details of the sbp2
>     protocol, say /dev/sbp2/1 or /dev/sbp2d1 or something
> 
> 4) I use that hotplug+udev magic to, say, pop up a window telling me that
>     my iPod was plugged in or something
> 
> 5) When I'm ready (and no sooner), I run some command like "sbp2login
>     /dev/sbp2/1" or something, which executes the login and thereby causes
>     hotplug+udev to create the disk device nodes just like it works today
> 
> 6) I sync up all my stuff, and then logout either using an sbp2logout
>     command on the sbp2 node, or eject on the disk node, don't really care
> 
> Default behavior could be just as it is today, if there were a module 
> option like sbp2_auto_login=1 or something.
> 
> Brilliant?  Or ignorant?  Please CC me on replies.  Thanks.
> 
> - DML
-- 
Ubuntu     - http://www.ubuntu.com/
Debian     - http://www.debian.org/
Linux 1394 - http://www.linux1394.org/
SwissDisk  - http://www.swissdisk.com/




