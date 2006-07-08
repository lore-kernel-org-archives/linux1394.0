Date: Sat, 08 Jul 2006 16:57:16 -0400
From: Ben Collins <bcollins@ubuntu.com>
Subject: Re: on patch "update pmac32_defconfig"
In-reply-to: <44AD0CAF.2080800@s5r6.in-berlin.de>
Message-id: <1152392236.11731.481.camel@grayson>
MIME-version: 1.0
References: <44AD0CAF.2080800@s5r6.in-berlin.de>
Content-type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Stefan Richter <stefanr@s5r6.in-berlin.de>
Cc: linux1394-devel@lists.sourceforge.net, Anton Blanchard <anton@samba.org>

On Thu, 2006-07-06 at 15:14 +0200, Stefan Richter wrote:
> > [POWERPC] update pmac32_defconfig
> >     
> >     Some updates to the pmac32_defconfig to make it more useful:
> ...
> >     - Disable eth1394, I doubt any has that hardware and it has a nasty
> >       habit of auto loading first and skewing network device numbering
> ...
> 
> Just a short comment: Anybody who has a FireWire controller has the
> hardware; eth1394 is just IPv4 over IEEE 1394 (RFC 2734), thus in itself
> hardware-independent. You are right though that the current method to
> insert eth1394 is too inflexible: The ieee1394 base driver has hardwired
> entries for RFC 2734 capability (if configured for that) which cause
> autoloading of eth1394 if a FireWire host adapter is present. Instead,
> an init script or the user should load eth1394, and eth1394 should
> insert the RFC 2734 entries into ieee1394. (If we implement that, the
> old behaviour should stay as an option though.)

Currently it only gets loaded if another host on the bus also supports
ip1394, right? I don't think that's an illogical thing to do.

Blacklisting it (if that's what you really want) is the more proper
thing to do. Forcing people to manually load the driver is not correct.

Anyone that connects two linux machines, or linux to a windows/macosx
machine should expect that things "just work". The "Networking" UI
should just show a firewire interface automagically, and that's what
happens now.

-- 
Ubuntu     - http://www.ubuntu.com/
Debian     - http://www.debian.org/
Linux 1394 - http://www.linux1394.org/
SwissDisk  - http://www.swissdisk.com/




