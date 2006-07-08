Date: Sat, 08 Jul 2006 17:57:55 -0400
From: Ben Collins <bcollins@ubuntu.com>
Subject: Re: on patch "update pmac32_defconfig"
In-reply-to: <44B026D8.8060904@s5r6.in-berlin.de>
Message-id: <1152395876.11731.494.camel@grayson>
MIME-version: 1.0
References: <44AD0CAF.2080800@s5r6.in-berlin.de>
	<1152392236.11731.481.camel@grayson>
	<44B026D8.8060904@s5r6.in-berlin.de>
Content-type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Stefan Richter <stefanr@s5r6.in-berlin.de>
Cc: linux1394-devel@lists.sourceforge.net, Anton Blanchard <anton@samba.org>

On Sat, 2006-07-08 at 23:42 +0200, Stefan Richter wrote:
> Ben Collins wrote:
> > On Thu, 2006-07-06 at 15:14 +0200, Stefan Richter wrote:
> [...]
> >>>     - Disable eth1394, I doubt any has that hardware and it has a nasty
> >>>       habit of auto loading first and skewing network device numbering 
> [...]
> >> The ieee1394 base driver has hardwired
> >> entries for RFC 2734 capability (if configured for that) which cause
> >> autoloading of eth1394 if a FireWire host adapter is present. Instead,
> >> an init script or the user should load eth1394, and eth1394 should
> >> insert the RFC 2734 entries into ieee1394. (If we implement that, the
> >> old behaviour should stay as an option though.)
> > 
> > Currently it only gets loaded if another host on the bus also supports
> > ip1394, right? I don't think that's an illogical thing to do.
> 
> It is also loaded if nothing else than the local host is present on the 
> bus (because the local host is a node with IP-over-1394 capability).
> 
> > Blacklisting it (if that's what you really want) is the more proper
> > thing to do. Forcing people to manually load the driver is not correct.
> 
> If you will, right now people are forced to manually load ohci1394 in 
> order to get IEEE 1394 network interfaces. ("Manually" = by an init 
> script, by a hardware probing tool, by hand, ...) Therefore, the init 
> script which loads ohci1394 or any other init script (e.g. a networking 
> init script) could also be made responsible to load eth1394.

No, it is loaded by udev. And udev loads it because of the module device
tables (PCI device table in that case), the same reason it currently
loads eth1394, or sbp2, or video1394/raw1394/dv1394 (ieee1394 device
tables).

This is the mechanism that we need to have for all our modules (it's the
kernel wide way of doing things). If we leave modules to be loaded using
some other mechanism, then that leaves distro maintainers and users
having to specially handle one driver.

So I think the solution you want is to have our internal probing ignore
the "local host" capabilities for matching drivers (which you mention as
well).

-- 
Ubuntu     - http://www.ubuntu.com/
Debian     - http://www.debian.org/
Linux 1394 - http://www.linux1394.org/
SwissDisk  - http://www.swissdisk.com/




