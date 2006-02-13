Message-ID: <43F0FBA9.90500@s5r6.in-berlin.de>
From: Stefan Richter <stefanr@s5r6.in-berlin.de>
MIME-Version: 1.0
Subject: Re: [PATCH] sbp2: update 36byte inquiry workaround (fix compatibility
 regression)
References: <tkrat.5fb1b168e0d808fe@s5r6.in-berlin.de>	<43EE574D.50301@s5r6.in-berlin.de> <17392.60453.542960.329839@fels.sger.harvard.edu>
In-Reply-To: <17392.60453.542960.329839@fels.sger.harvard.edu>
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Mon Feb 13 13:37:08 2006
Content-Type: text/plain; charset=us-ascii; format=flowed
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: andreas_plesch@harvard.edu
Cc: linux1394-devel@lists.sourceforge.net

Andreas Plesch wrote:
> Hello Stefan,
> 
> I still have the QPS DVD writer and run 2.6.14-gentoo-r5 on an amd
> nvidia chipset. As far as I could see the linux1394 patches for 2.6.14
> applied cleanly and I could do 'make modules' and 'make
> modules_install' to recompile and reinstall the ieee1394 modules.
> 
> After loading ieee1394 and sbp2 I got this kernel message:
> 
> ieee1394: sbp2: Driver forced to serialize I/O (serialize_io=1)
> ieee1394: sbp2: Try serialize_io=0 for better performance
> 
> After compiling and loading ohci1394 the kernel logs:
> 
> ohci1394: fw-host0: OHCI-1394 1.1 (PCI): IRQ=[217]  MMIO=[b0104000-b01047ff]  Max Packet=[2048]  IR/IT contexts=[4/8]
> ieee1394: Host added: ID:BUS[0-00:1023]  GUID[00e0810000237e5a]
> 
> Plugging in the dvd writer and powering it on did not result in any
> kernel messages. Unplugging and replugging also did not result in any
> kernel messages.
> 
> Hotplugging usb flash drives works but I do not have another firewire
> device to test firewire hotplugging.
> 
> I enabled sbp2 debug 2 output in sbp2.c and got this after removing and
> reloading the sbp2 module:
> 
> ieee1394: sbp2: sbp2_module_init
> ieee1394: sbp2: Driver forced to serialize I/O (serialize_io=1)
> ieee1394: sbp2: Try serialize_io=0 for better performance
> 
> eg. not much more info. The drive never appears to be known to the kernel ?
> 
> Please let me know if there is anything else I can do, sofar I cannot seem
> any more progress.

Thanks a lot for testing.

Whatever the problem is here, it is not caused by sbp2. What about the 
original kernel 2.6.14-gentoo-r5? What if you enable "excessive 
debugging output" for the 1394 drivers?
-- 
Stefan Richter
-=====-=-==- --=- -==-=
http://arcgraph.de/sr/



