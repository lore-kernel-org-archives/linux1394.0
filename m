From: Wolfgang Pfeiffer <roto@gmx.net>
Subject: Re: Addendum III (Promised: the last one :) Re: [PPC] 2.6.14.1: Loading FireWire disk fails. [ ... ]"
Message-ID: <20051130191603.GA2891@localhost>
References: <20051113181401.GA3038@localhost> <20051126204300.GB2901@localhost> <20051126221454.GD2901@localhost> <4389C6EE.1070800@s5r6.in-berlin.de> <20051127171731.GA2899@localhost> <438A4476.9010601@s5r6.in-berlin.de> <20051129232728.GA3267@localhost> <438D6611.4030000@s5r6.in-berlin.de>
MIME-Version: 1.0
In-Reply-To: <438D6611.4030000@s5r6.in-berlin.de>
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Wed Nov 30 11:17:06 2005
Content-Type: text/plain; charset=us-ascii
Content-Transfer-Encoding: 8bit
Content-Disposition: inline
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Stefan Richter <stefanr@s5r6.in-berlin.de>
Cc: linux1394-devel@lists.sourceforge.net

On Wed, Nov 30, 2005 at 09:42:57AM +0100, Stefan Richter wrote:
> Wolfgang Pfeiffer wrote:
> >Hi Stefan
> >
> >The most important first: Success! ... :)
> 
> Yes, I believe we are spiralling towards a solution.
> 
> ...
> >>in comment signs:
> >>
> >>>/*	hpsb_write(host, LOCAL_BUS | ALL_NODES, get_hpsb_generation(host),
> >>>		   (CSR_REGISTER_BASE | CSR_BROADCAST_CHANNEL),
> >>>		   &bc, sizeof(quadlet_t));
> >>>*/
> >
> >
> >This last one worked:
> >
> >
> >----------------------------------------------------------
> >$ uname -a
> >Linux debby 2.6.14.1-untouched #1 Wed Nov 16 15:13:45 CET 2005 ppc 
> >GNU/Linux
> 
> ...
> >>If this does not succeed, take the hpsb_write call out of comments again 
> >>and replace the line
> >>
> >>>			hpsb_send_phy_config(host, root_node, -1);
> >>
> >>shortly below in the same function by a single ; (semicolon) and see if 
> >>that lets nodemgr recognize the disk.
> >
> >The latter wasn't necessary ...
> 
> Good. However we cannot simply remove the hpsb_write above but should 
> replace it by a more sophisticated procedure, or at least defer it to 
> after we got the ROMs from all nodes.
> 
> What do
> 
>    ls /sys/bus/ieee1394/devices/*/bus_options
>    cat /sys/bus/ieee1394/devices/*/bus_options
> 
> show after the disk was recognized properly?

[root@ 17:45:02]# ls /sys/bus/ieee1394/devices/*/bus_options
/sys/bus/ieee1394/devices/000393fffecde4c4/bus_options
/sys/bus/ieee1394/devices/0030ffa046010cd5/bus_options


[root@ 17:47:32]# cat /sys/bus/ieee1394/devices/*/bus_options
IRMC(1) CMC(1) ISC(1) BMC(0) PMC(0) GEN(3) LSPD(2) MAX_REC(2048) MAX_ROM(2) CYC_CLK_ACC(100)
IRMC(0) CMC(0) ISC(0) BMC(0) PMC(0) GEN(0) LSPD(2) MAX_REC(64) MAX_ROM(0) CYC_CLK_ACC(255)



And the solution so far does not seem to be stable: An hour ago I
switched on the Firewire disk, and /dev/sda was not created, IIRC
(hal/hotplug problem?). 

After this failure I rebooted the computer about 3 times, each instance
with no probs as to the SCSI disk getting recognised by the system ..

BTW:

Today I remembered again that the whole SCSI disk in its case fell
down from my table, about 70 cm (not a yard) high, on a thick,
relatively soft carpet on the floor. This happened about 6 months
ago. Nothing broke, as far as I can say, and the disk still worked
even after that leap from my desk ... but who knows ...

When I slowly turn this disk in my hand - after having switched it off
 .. :) - all I hear is a soft, very faint and single click: The sound
of the arm, one of the platters?  ... But as I wrote: Usually no bigger
problems so far that I'd knew about after this leap ...

Except:
If I recall correctly it was *sometimes* a problem, from the beginning
after I hooked this disk to this Powerbook (about 11 months ago) to get
it recognised by the system .. but usually I fixed this by unloading
and reloading sg, scsi_mod, ieee1394, sbp2, sd_mod, ohci_hcd, ohci1394
etc.




> 
> >>BTW, what is the manufacturer and model of the disk enclosure? Do you 
> >>know what chips are in there?
> >
> >This seems to be the disk:
> >Vendor: LSILogic  Model: SYM13FW500-Disk   Rev: 1.00
> >
> >It's not clear to me as to what the enclosure and the little board the
> >disk is attached to are: The package for the enclosure says (amongst
> >other things):
> >----------------------------
> >Firewire MD2-FW2
> >2.5" Hard Disk
> >
> >made by Datafab Systems Inc.
> >---------------------------
> >
> >I made a picture of the bottom side of the board that the disk is
> >attached to (~ 270 KB, sorry: I'm not a GIMP expert):
> >http://wolfgangpfeiffer.com/scsi.disk.2.scaled.jpg
> 
> Thanks.
> 
> >Do you know a 
> >cat /proc/dev<whatever>
> >incantation to learn more about the enclosure/board of the disk?
> 
> The utility gscanbus shows some contents of nodes' ROMs which may 
> contain information about the hardware. However this information is 
> incomplete or perhaps even misleading (Prolific bridges showing version 
> numbers that resemble Oxford Semiconductor bridges...) since firmware 
> programmers could put anything they want into it. Only a look at the 
> hardware is really conclusive.

'K: gscanbus says on 

S400 1394:
-----------------------------------------------------------------

SelfID Info
-----------
Physical ID: 0
Link active: Yes
Gap Count: 63
PHY Speed: S400
PHY Delay: <=144ns
IRM Capable: No
Power Class: None
Port 0: Connected to parent node
Port 1: Not connected
Port 2: Not connected
Init. reset: Yes

CSR ROM Info
------------
GUID: 0x0030FFA046010CD5
Node Capabilities: 0x000083C0
Vendor ID: 0x000030FF
Unit Spec ID: 0x0000609E
Unit SW Version: 0x00010483
Model ID: 0x00000000
Nr. Textual Leafes: 2

Vendor:  DATAFAB SYSTEMS, INC.
Textual Leafes: 
1394
MD2-FW2

AV/C Subunits
-------------
N/A
-----------------------------------------------------------------


on S400 Linux ohci1394:
###########################################

SelfID Info
-----------
Physical ID: 2
Link active: Yes
Gap Count: 63
PHY Speed: S400
PHY Delay: <=144ns
IRM Capable: Yes
Power Class: None
Port 0: Connected to child node
Init. reset: No

CSR ROM Info
------------
GUID: 0x000393FFFECDE4C4
Node Capabilities: 0x000083C0
Vendor ID: 0x00000393
Unit Spec ID: 0x0000005E
Unit SW Version: 0x00000001
Model ID: 0x00000000
Nr. Textual Leafes: 1

Vendor:  Apple Computer, Inc.
Textual Leafes: 
Linux - ohci1394

AV/C Subunits
-------------
N/A

###########################################


S400 unknown:
===============================

SelfID Info
-----------
Physical ID: 1
Link active: No
Gap Count: 63
PHY Speed: S400
PHY Delay: <=144ns
IRM Capable: No
Power Class: -1W
Port 0: Not connected
Port 1: Connected to parent node
Port 2: Connected to child node
Init. reset: No

CSR ROM Info
------------
GUID: 0x0000000000000000
Node Capabilities: 0x00000000
Vendor ID: 0x00000000
Unit Spec ID: 0x00000000
Unit SW Version: 0x00000000
Model ID: 0x00000000
Nr. Textual Leafes: 0

Vendor: (null)
Textual Leafes: 

AV/C Subunits
-------------
N/A
===============================


> 
> BTW, I have an old LSI based CD-RW too which sometimes has difficulties 
> to be detected (either ROM reads or SBP-2 login). So far I came not up 
> with the idea to disable the IRM; I will check if that or my proposed 
> patch makes a difference here too. I don't know exactly what bridge is 
> in there because the enclosure has tamper-proof screws.
> 
> ...
> >I had to recompile the whole kernel (took me nearly 40 minutes)
> >because I didn't see how to print the needed kernel version into the
> >modules via the compile of only the drivers/ieee1394/ directory:
> 
> I always recompile drivers from within the kernel source tree where I 
> configured and built the currently running kernel, 

yes: Exactly what I did (provided I didn't mess up something .. :)

Note: I'm on Debian.

In spite of that I got, IIRC, not a 
2.6.14.1-untouched
label printed into the new drivers (that I expected and needed), but
simply a
2.6.14.1 
label. Which will run me probably in modprobe errors when I
copy a driver with the '2.6.14.1' label to the '2.6.14.1-untouched'
kernel modules folder, and then try to modprobe it ... :)

The problem I have *perhaps* is that either the con.vars file in its
entirety in the upper kernel source level does not get read by make
when recompiling the drivers or, if this file is read, this single
line

APPEND_TO_VERSION = -untouched

is being omitted by the 'make' build process.

APPEND_TO_VERSION = -untouched
might be Debian specific, and ignored by make. Perhaps.
Not being sure on that .... 

Here's con.vars:
--------------------------------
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
--------------------------------


> except when updating 
> to a new kernel release. Once the kernel image and modules were built, 
> modifications to the 1394 drivers cause "make" or "make modules" to 
> recompile only the modified parts. 

Interesting. I'll probably try that next time: Yesterday I fed
something like 
MAKEFLAGS="CC=gcc-4.0"  fakeroot make drivers/ieee1394/*.ko
to make .... a glance to 'make help' *might* suggest this to be
correct ... don't know ..


> Of course I have the 1394 drivers 
> configured as modules too. Before modifications I usually put the 
> original sources aside, e.g. to linux-2.6.x/drivers/ieee1394.orig.

... something similar to this was what I did, too .... Except that I
copied the original drivers to somewhere outside the kernel modules
folder ...

> 
> Then, the new modules can be installed and reloaded. Similarly, the 
> original drivers can be reinstalled after such experiments. That works 
> flawlessly without reboot, except if I seriously break something.


Thanks for letting me know all this.


Until then ..

Best Regards
Wolfgang

-- 
Wolfgang Pfeiffer
http://profiles.yahoo.com/wolfgangpfeiffer

Key ID: E3037113
Key fingerprint = A8CA 9D8C 54C4 4CC1 0B26  AA3C 9108 FB42 E303 7113



