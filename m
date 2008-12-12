Message-ID: <4942D6D1.3080904@s5r6.in-berlin.de>
Date: Fri, 12 Dec 2008 22:25:37 +0100
From: Stefan Richter <stefanr@s5r6.in-berlin.de>
MIME-Version: 1.0
Subject: Re: [Bug 12206] New: Freecom 1TB Firewire drive claims max_rom =
	2 but can only handle max_rom = 0
References: <bug-12206-4803@http.bugzilla.kernel.org/>
In-Reply-To: <bug-12206-4803@http.bugzilla.kernel.org/>
Content-Type: text/plain; charset=ISO-8859-1
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: linux1394-devel@lists.sourceforge.net

For the list to know.

bugme-daemon@bugzilla.kernel.org wrote:
> http://bugzilla.kernel.org/show_bug.cgi?id=12206
> 
>            Summary: Freecom 1TB Firewire drive claims max_rom = 2 but can
>                     only handle max_rom = 0
>            Product: Drivers
>            Version: 2.5
>      KernelVersion: 2.6.22
>           Platform: All
>         OS/Version: Linux
>               Tree: Mainline
>             Status: NEW
>           Severity: normal
>           Priority: P1
>          Component: IEEE1394
>         AssignedTo: drivers_ieee1394@kernel-bugs.osdl.org
>         ReportedBy: cm1@mumac.de
> 
> 
> Latest working kernel version:
> None
> 
> Earliest failing kernel version:
> None
> 
> Distribution:
> Debian Etch, Kernel 2.6.22 from backports.org
> 
> Hardware Environment:
> - Gigabyte GA-MA790GP-DS4H (AMD790GP, TI OHCI 1394 controller)
> - AMD Phenom 9550
> - 32 bits
> - 2GB RAM
> - Freecom FireWire Harddrive 1TB
> 
> Software Environment:
> N/A
> 
> Problem Description:
> When connecting the Freecom drive, the IEEE subsystem recognizes the new node
> but fails to configure it. I added debug prints to the drivers and the outcome
> was the following:
> 
> ohci1394: fw-host0: OHCI-1394 1.1 (PCI): IRQ=[17]  MMIO=[fdcff000-fdcff7ff] 
> Max Packet=[2048]  IR/IT contexts=[4/8]
> csr1212: bus_read(0xfffff0000400, 64)
> csr1212: kv_len = 20
> ieee1394: Node added: ID:BUS[0-00:1023]  GUID[0001db800000007b]
> csr1212: bus_read(0xfffff0000400, 1024)
> csr1212: kv_len = 16
> ieee1394: Host added: ID:BUS[0-01:1023]  GUID[00a8d5e000001fd0]
> ieee1394: processing root directory for 0-00:1023
> ieee1394: processing root dir entry: key.id = 3, key.type = 0, value =
> 0x00001b8c
> csr1212: bus_read(0xfffff0000480, 64)
> csr1212: kv_len = 4116
> csr1212: kv_len ends beyond ConfigROM; kv->offset = 1152, cache->offset = 1024,
> cache->size = 1024
> ieee1394: processing root directory for 0-01:1023
> ieee1394: processing root dir entry: key.id = 3, key.type = 0, value =
> 0x0000a8d5
> ieee1394: processing root dir entry: key.id = 1, key.type = 2, value =
> 0x00000006
> ieee1394: processing root dir entry: key.id = 12, key.type = 0, value =
> 0x000083c0
> 
> Note how csr1212 tries to read 64 bytes from the bus to get a textual node with
> the vendor name but gets a length of 4116 bytes which exceeds the size of the
> configuration ROM. Using an [outdated and hacked] version of ieee1394diag, it
> showed the same general problem; further poking around reveiled that the first
> quadlet of the textual node had the same CRC checksum as the bus info block.
> That was too much of a coincidence, of course -- it seemed as if the read_bus()
> operation returned the same buffer as when it was previously called to get the
> bus info block.
> 
> Seeing all the quirks in csr1212.c about devices claiming max_rom values which
> they can't handle, I forced the max_rom value down to 4 bytes and, presto, the
> hard disk was recognized properly and works fine ever since.
> 
> I would suggest to add a module parameter to ieee1394 (in csr1212.c) like so:
> 
> #include <linux/module.h>
> #include <linux/moduleparam.h>
> 
> static int max_rom_io = -1;
> module_param(max_rom_io, int, S_IRUGO | S_IWUSR);
> MODULE_PARM_DESC(max_rom_io, "maximum I/O size for configuration ROM; default:
> -1 (use node default), values: 0/1/2 (maps to 4/64/1024 bytes)");
> 
> Further down in csr1212.c, allow the module parameter to override the max_rom
> value retrieved from the device:
> 
> 
> *** existing code ***
>         if (!csr->ops->get_max_rom) {
>                 csr->max_rom = mr_map[0];       /* default value */
>         } else {
>                 int i = csr->ops->get_max_rom(csr->bus_info_data,
>                                               csr->private);
>                 if (i & ~0x3)
>                         return -EINVAL;
>                 csr->max_rom = mr_map[i];
>         }
> 
> *** new code ***
>         /* allow module parameter to override max_rom */
>         if (max_rom_io != -1 && (max_rom_io & ~0x3) == 0)
>                 csr->max_rom = mr_map[max_rom_io];
> 
> 
> I did not include a patch because my kernel is rather old (2.6.22), has patches
> from Debian, etc.
> 
> 
> Steps to reproduce:
> - Attach a Freecom FireWide 1TB Harddrive to any any firewire-capable Linux
> box.
> 
> 

To have replies recorded in bugzilla, Cc
bugme-daemon@bugzilla.kernel.org and leave [Bug 12206] in the subject.
-- 
Stefan Richter
-=====-==--- ==-- -==--
http://arcgraph.de/sr/



