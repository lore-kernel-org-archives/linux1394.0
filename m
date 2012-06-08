Date: Fri, 8 Jun 2012 20:37:57 +0200
From: Stefan Richter <stefanr@s5r6.in-berlin.de>
Subject: Re: Firewire cameras "disappear" on log out?
Message-ID: <20120608203757.1caff693@stein>
In-Reply-To: <loom.20120608T160333-743@post.gmane.org>
References: <loom.20120608T160333-743@post.gmane.org>
Mime-Version: 1.0
Content-Type: text/plain; charset=US-ASCII
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Bram Bouwens <bram@bouwens.org>
Cc: linux1394-devel@lists.sourceforge.net

On Jun 08 Bram Bouwens wrote:
> We have set up an experimental situation with 2 firewire cameras on a Linux box.
> They do work, both with coriander and our measurement program. But when the
> user is logged out from the (X) console, they disappear, i.e. the /dev/fw1 and 2
> are no longer there. Also firecontrol only sees 1 node on the bus.
> When the user logs in again, they don't reappear until the cable is unplugged
> and plugged in again.
> 
> Does this make sense?

That's of course not supposed to happen.

> IMHO it makes perfect sense to run our measurements
> from a background process or remotely, no need to have a user on the console.
> 
> Details: 
> - Scientific Linux CERN SLC release 6.2, kernel 2.6.32-220.4.1.el6.x86_64
> - AVT Pike F100B cameras

The firewire-core and -ohci in kernel 2.6.32 are somewhat old, lacking
some features, and featuring some bugs.  For applications like yours
(IIDC cameras, especially more than one per bus), kernel 2.6.36 or newer
is recommendable.  Or you use the old legacy drivers ieee1394 + ohci1394 +
raw1394 + video1394 which may or may not still be distributed with this
kernel.

However, the firewire-core/ -ohci deficiencies in this old kernel should
not lead to a kind of behavior that you are seeing, AFAICT.

> On logout there are errors: 
> 
> Jun  8 15:29:30 pcxx abrt[13551]: saved core dump of pid 2652 (/usr/bin/Xorg) to
> /var/spool/abrt/ccpp-2012-06-08-15:29:29-2652.new/coredump (37335040 bytes)
> Jun  8 15:29:30 pcxx abrtd: Directory 'ccpp-2012-06-08-15:29:29-2652' creation
> detected

That's not supposed to happen either.

> Jun  8 15:29:30 pcxx NetworkManager[1778]: <error> [1339162170.813070]
> [nm-manager.c:1360] user_proxy_init(): could not init user settings proxy: (3)
> Could not get owner of name 'org.freedesktop.NetworkManagerUserSettings': no
> such name
> 
> When plugging in the cameras again:
> 
> Jun  8 15:52:41 pcxx kernel: firewire_core: created device fw1: GUID 000a47011008106c, S400
> Jun  8 15:52:41 pcxx kernel: firewire_core: created device fw2: GUID 000a470110073069, S400
> Jun  8 15:52:41 pcxx kernel: firewire_core: phy config: card 0, new root=ffc1, gap_count=63
> 
> Any other info needed?

What controller card is this?  (Make and model of the card; designation of
the link layer chip according to "lspci -nn | grep 1394".)

AVT PIKE F-100 are 1394b-S800 cameras, but they are reported as connected
at S400 by the kernel.  Is this expected, i.e. are you using them on an
S400 card or behind an S400 repeater?

How do you supply power to the cameras --- via their HIROSE connector or
via FireWire bus?  If via FireWire, and if the controller is a PCI or PCIe
expansion board, then be aware that the card needs to be connected
directly to the PSU via an extra power supply cable.  Some PCI or PCIe
cards don't have a power cable connector, or the whoever assembled the PC
might not have connected the card.  In either case, the card will not be
able to supply FireWire bus power to the extent that the 1394
specification requires (up to 1.5 A per port, sustained, with certain
limits to voltage ripple).

Also check that all other PC components, especially CPU and GPU, are
properly powered and not driven outside their specs.

Do you use 3rd party kernel drivers?

What does the kernel log show if you
  - log in,
  - plug the cameras in,
  - run "echo -1 > /sys/module/firewire_ohci/parameters/debug" as root
  - log out, i.e. reproduce the magical disappearance of the cameras
  - check what was added to the kernel log?
(After this, run "echo 0 > /sys/module/firewire_ohci/parameters/debug" to
get rid of firewire events logging again.)
-- 
Stefan Richter
-=====-===-- -==- -=---
http://arcgraph.de/sr/



