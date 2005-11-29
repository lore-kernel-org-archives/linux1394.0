From: Wolfgang Pfeiffer <roto@gmx.net>
Subject: Re: Addendum III (Promised: the last one :) Re: [PPC] 2.6.14.1: Loading FireWire disk fails. [ ... ]"
Message-ID: <20051129232728.GA3267@localhost>
References: <20051113181401.GA3038@localhost> <20051126204300.GB2901@localhost> <20051126221454.GD2901@localhost> <4389C6EE.1070800@s5r6.in-berlin.de> <20051127171731.GA2899@localhost> <438A4476.9010601@s5r6.in-berlin.de>
MIME-Version: 1.0
In-Reply-To: <438A4476.9010601@s5r6.in-berlin.de>
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Tue Nov 29 15:28:02 2005
Content-Type: text/plain; charset=us-ascii
Content-Transfer-Encoding: 8bit
Content-Disposition: inline
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Stefan Richter <stefanr@s5r6.in-berlin.de>
Cc: linux1394-devel@lists.sourceforge.net

Hi Stefan

The most important first: Success! ... :)
Please scroll down  ...

On Mon, Nov 28, 2005 at 12:42:46AM +0100, Stefan Richter wrote:
> 
> Wolfgang, could you do me another favor? Take the original sources of 
> Linux 2.6.14.x, open the file drivers/ieee1394/nodemgr.c in an editor, 
> go to the function nodemgr_do_irm_duties, enclose the lines
> >	hpsb_write(host, LOCAL_BUS | ALL_NODES, get_hpsb_generation(host),
> >		   (CSR_REGISTER_BASE | CSR_BROADCAST_CHANNEL),
> >		   &bc, sizeof(quadlet_t));
> in comment signs:
> >/*	hpsb_write(host, LOCAL_BUS | ALL_NODES, get_hpsb_generation(host),
> >		   (CSR_REGISTER_BASE | CSR_BROADCAST_CHANNEL),
> >		   &bc, sizeof(quadlet_t));
> >*/

This last one worked:


----------------------------------------------------------
$ uname -a
Linux debby 2.6.14.1-untouched #1 Wed Nov 16 15:13:45 CET 2005 ppc GNU/Linux


$ diff -u /home/shorty/sources.2.6/kernel-org-source/linux-2.6.14/linux-2.6.11/drivers/ieee1394/nodemgr.c /home/shorty/backups/nodemgr.c
--- /home/shorty/sources.2.6/kernel-org-source/linux-2.6.14/linux-2.6.11/drivers/ieee1394/nodemgr.c     2005-11-29 18:29:52.000000000 +0100
+++ /home/shorty/backups/nodemgr.c      2005-11-29 18:15:27.000000000 +0100
@@ -1428,10 +1428,9 @@
 
        bc = cpu_to_be32(host->csr.broadcast_channel);
 
-       /*      hpsb_write(host, LOCAL_BUS | ALL_NODES, get_hpsb_generation(host),
+       hpsb_write(host, LOCAL_BUS | ALL_NODES, get_hpsb_generation(host),
                   (CSR_REGISTER_BASE | CSR_BROADCAST_CHANNEL),
                   &bc, sizeof(quadlet_t));
-       */
 
        /* If there is no bus manager then we should set the root node's
         * force_root bit to promote bus stability per the 1394
------------------------------------------------------------------------

/home/shorty/backups/nodemgr.c is the untouched file as delivered from
kernel.org, as I hope ...

linux-2.6.11 is in the path above because I simply use an old 2.6.11
source and patch it sometimes with later kernel.patches for later kernel
versions as they appear from time to time on kernel.org ...

> and recompile and reload the modules without the disable_irm parameter. 
> I think another debug log after this modification is not necessary, I 
> would only like to know if the disk is recognized then.
> 
> If this does not succeed, take the hpsb_write call out of comments again 
> and replace the line
> >			hpsb_send_phy_config(host, root_node, -1);
> shortly below in the same function by a single ; (semicolon) and see if 
> that lets nodemgr recognize the disk.

The latter wasn't necessary ...

> 
> BTW, what is the manufacturer and model of the disk enclosure? Do you 
> know what chips are in there?

This seems to be the disk:
Vendor: LSILogic  Model: SYM13FW500-Disk   Rev: 1.00

It's not clear to me as to what the enclosure and the little board the
disk is attached to are: The package for the enclosure says (amongst
other things):
----------------------------
Firewire MD2-FW2
2.5" Hard Disk

made by Datafab Systems Inc.
---------------------------

I made a picture of the bottom side of the board that the disk is
attached to (~ 270 KB, sorry: I'm not a GIMP expert):
http://wolfgangpfeiffer.com/scsi.disk.2.scaled.jpg

I doubt it'll help much ...

Do you know a 
cat /proc/dev<whatever>
incantation to learn more about the enclosure/board of the disk?


Here's syslog, an excerpt from the time I switched on the SCSI disk, IIRC:

Nov 29 22:01:36 debby kernel: [  208.386070] ieee1394: received packet: ffc2ed20 ffc00000 00000000
Nov 29 22:01:36 debby kernel: [  208.386082] ohci1394: fw-host0: Single packet rcv'd
Nov 29 22:01:36 debby kernel: [  208.387042] ohci1394: fw-host0: Packet received from node 0 ack=0x11 spd=2 tcode=0x1 length=28 ctx=0 tlabel=48
Nov 29 22:01:36 debby kernel: [  208.388154] ieee1394: received packet: ffc20510 ffc0fffe 00000000 00080000
Nov 29 22:01:36 debby kernel: [  208.388193]   Vendor: LSILogic  Model: SYM13FW500-Disk   Rev: 1.00
Nov 29 22:01:36 debby kernel: [  208.389633]   Type:   Direct-Access                      ANSI SCSI revision: 00
Nov 29 22:01:36 debby kernel: [  208.396263] Attached scsi generic sg0 at scsi0, channel 0, id 0, lun 0,  type 0
Nov 29 22:01:37 debby kernel: [  208.715512] ieee1394: send packet at S400: ffc0f110 ffc2ffff f0010008 00080000
Nov 29 22:01:37 debby kernel: [  208.715539] ohci1394: fw-host0: Inserting packet for node 0-00:1023, tlabel=60, tcode=0x1, speed=2
Nov 29 22:01:37 debby kernel: [  208.716652] ohci1394: fw-host0: Waking transmit DMA ctx=0


Something different:

On compiling one single modules dir, to prevent having to compile the
whole driver again:


I had to recompile the whole kernel (took me nearly 40 minutes)
because I didn't see how to print the needed kernel version into the
modules via the compile of only the drivers/ieee1394/ directory:

MAKEFLAGS="CC=gcc-4.0"  fakeroot make drivers/ieee1394/*.ko

the latter command did not read the conf.vars file, or at least not the 
'APPEND_TO_VERSION' line
----------------------------------------------
VERSION          = 2
PATCHLEVEL       = 6
SUBLEVEL        = 14
EXTRAVERSION     = .1
APPEND_TO_VERSION = -untouched
KPKG_SELECTED_MODULES = 
Debian Revision  = 20051116
KPKG_ARCH        = 
do_parallel      = 
fast_dep         =
----------------------------------------------

So I had a wrong kernel version printed to the drivers, via the make
compile from above, IIRC:
----------------------------------------------------
modinfo /home/shorty/sources.2.6/kernel-org-source/linux-2.6.14/linux-2.6.11/drivers/ieee1394/sbp2.ko
filename:       /home/shorty/sources.2.6/kernel-org-source/linux-2.6.14/linux-2.6.11/drivers/ieee1394/sbp2.ko
license:        GPL
description:    IEEE-1394 SBP-2 protocol driver
author:         Ben Collins <bcollins@debian.org>
srcversion:     0AFD0D13F1BB7F9BFA9D439
alias:          ieee1394:ven*mo*sp0000609Ever00010483*
depends:        scsi_mod,ieee1394
vermagic:       2.6.14.1 gcc-4.0
parm:           max_speed:Force max speed (3 = 800mb, 2 = 400mb, 1 = 200mb, 0 = 100mb) (int)
parm:           serialize_io:Serialize I/O coming from scsi drivers (default = 1, faster = 0) (int)
parm:           max_sectors:Change max sectors per I/O supported (default = 255) (int)
parm:           exclusive_login:Exclusive login to sbp2 device (default = 1) (int)
parm:           force_inquiry_hack:Force SCSI inquiry hack (default = 0) (int)
-----------------------------------------------

And I expected the vermagic line to be:
vermagic:       2.6.14.1-untouched gcc-4.0

(The whole thing is corrected now by compiling the whole kernel sources)

In short:
Is there a command line switch for 'make' to feed a special kernel
version name into a driver, or is this only possible via the
LOCALVERSION kernel config option or by changing the 
"EXTRAVERSION" manually in the con.vars file before doing the compile?

Thanks a lot.

And congratulations for the good work ... :)

Best Regards
Wolfgang


-- 
Wolfgang Pfeiffer
http://profiles.yahoo.com/wolfgangpfeiffer

Key ID: E3037113
Key fingerprint = A8CA 9D8C 54C4 4CC1 0B26  AA3C 9108 FB42 E303 7113



