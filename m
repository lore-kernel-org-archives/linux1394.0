Message-ID: <438D6611.4030000@s5r6.in-berlin.de>
From: Stefan Richter <stefanr@s5r6.in-berlin.de>
MIME-Version: 1.0
Subject: Re: Addendum III (Promised: the last one :) Re: [PPC] 2.6.14.1: Loading
 FireWire disk fails. [ ... ]"
References: <20051113181401.GA3038@localhost> <20051126204300.GB2901@localhost> <20051126221454.GD2901@localhost> <4389C6EE.1070800@s5r6.in-berlin.de> <20051127171731.GA2899@localhost> <438A4476.9010601@s5r6.in-berlin.de> <20051129232728.GA3267@localhost>
In-Reply-To: <20051129232728.GA3267@localhost>
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Wed Nov 30 00:44:02 2005
Content-Type: text/plain; charset=us-ascii; format=flowed
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Wolfgang Pfeiffer <roto@gmx.net>
Cc: linux1394-devel@lists.sourceforge.net

Wolfgang Pfeiffer wrote:
> Hi Stefan
> 
> The most important first: Success! ... :)

Yes, I believe we are spiralling towards a solution.

...
>>in comment signs:
>>
>>>/*	hpsb_write(host, LOCAL_BUS | ALL_NODES, get_hpsb_generation(host),
>>>		   (CSR_REGISTER_BASE | CSR_BROADCAST_CHANNEL),
>>>		   &bc, sizeof(quadlet_t));
>>>*/
> 
> 
> This last one worked:
> 
> 
> ----------------------------------------------------------
> $ uname -a
> Linux debby 2.6.14.1-untouched #1 Wed Nov 16 15:13:45 CET 2005 ppc GNU/Linux

...
>>If this does not succeed, take the hpsb_write call out of comments again 
>>and replace the line
>>
>>>			hpsb_send_phy_config(host, root_node, -1);
>>
>>shortly below in the same function by a single ; (semicolon) and see if 
>>that lets nodemgr recognize the disk.
> 
> The latter wasn't necessary ...

Good. However we cannot simply remove the hpsb_write above but should 
replace it by a more sophisticated procedure, or at least defer it to 
after we got the ROMs from all nodes.

What do

    ls /sys/bus/ieee1394/devices/*/bus_options
    cat /sys/bus/ieee1394/devices/*/bus_options

show after the disk was recognized properly?

>>BTW, what is the manufacturer and model of the disk enclosure? Do you 
>>know what chips are in there?
> 
> This seems to be the disk:
> Vendor: LSILogic  Model: SYM13FW500-Disk   Rev: 1.00
> 
> It's not clear to me as to what the enclosure and the little board the
> disk is attached to are: The package for the enclosure says (amongst
> other things):
> ----------------------------
> Firewire MD2-FW2
> 2.5" Hard Disk
> 
> made by Datafab Systems Inc.
> ---------------------------
> 
> I made a picture of the bottom side of the board that the disk is
> attached to (~ 270 KB, sorry: I'm not a GIMP expert):
> http://wolfgangpfeiffer.com/scsi.disk.2.scaled.jpg

Thanks.

> Do you know a 
> cat /proc/dev<whatever>
> incantation to learn more about the enclosure/board of the disk?

The utility gscanbus shows some contents of nodes' ROMs which may 
contain information about the hardware. However this information is 
incomplete or perhaps even misleading (Prolific bridges showing version 
numbers that resemble Oxford Semiconductor bridges...) since firmware 
programmers could put anything they want into it. Only a look at the 
hardware is really conclusive.

BTW, I have an old LSI based CD-RW too which sometimes has difficulties 
to be detected (either ROM reads or SBP-2 login). So far I came not up 
with the idea to disable the IRM; I will check if that or my proposed 
patch makes a difference here too. I don't know exactly what bridge is 
in there because the enclosure has tamper-proof screws.

...
> I had to recompile the whole kernel (took me nearly 40 minutes)
> because I didn't see how to print the needed kernel version into the
> modules via the compile of only the drivers/ieee1394/ directory:

I always recompile drivers from within the kernel source tree where I 
configured and built the currently running kernel, except when updating 
to a new kernel release. Once the kernel image and modules were built, 
modifications to the 1394 drivers cause "make" or "make modules" to 
recompile only the modified parts. Of course I have the 1394 drivers 
configured as modules too. Before modifications I usually put the 
original sources aside, e.g. to linux-2.6.x/drivers/ieee1394.orig.

Then, the new modules can be installed and reloaded. Similarly, the 
original drivers can be reinstalled after such experiments. That works 
flawlessly without reboot, except if I seriously break something.
-- 
Stefan Richter
-=====-=-=-= =-== ====-
http://arcgraph.de/sr/



