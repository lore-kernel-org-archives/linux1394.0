Message-ID: <499AFB70.4000400@s5r6.in-berlin.de>
Date: Tue, 17 Feb 2009 19:01:20 +0100
From: Stefan Richter <stefanr@s5r6.in-berlin.de>
MIME-Version: 1.0
Subject: Re: [Bug 12725] New: login into firewire disk fails with 64K PAGE_SIZE
	kernel on ppc64
References: <bug-12725-4803@http.bugzilla.kernel.org/>
In-Reply-To: <bug-12725-4803@http.bugzilla.kernel.org/>
Content-Type: text/plain; charset=ISO-8859-1
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
Cc: linux1394-devel@lists.sourceforge.net, bugme-daemon@bugzilla.kernel.org

(Olaf, if you reply by mail, please Cc
linux1394-devel@lists.sourceforge.net)

bugme-daemon@bugzilla.kernel.org wrote:
> http://bugzilla.kernel.org/show_bug.cgi?id=12725
...
> spb2 fails to login into a Maxtor OneTouch with Error logging into target on an
> Apple PowerMac G5.
> 
> works with 4K PAGE_SIZE test kernel.
> fails with 64K PAGE_SIZE kernel.

Interesting failure mode.

> ohci1394 0001:03:0e.0: enabling device (0000 -> 0002)
> ohci1394: fw-host0: OHCI-1394 1.0 (PCI): IRQ=[40]  MMIO=[80200000-802007ff] 
> Max Packet=[4096]  IR/IT contexts=[8/8]
> ieee1394: Host added: ID:BUS[0-00:1023]  GUID[000a95fffebab0e8]
> ieee1394: Error parsing configrom for node 0-00:1023
> ieee1394: Node changed: 0-00:1023 -> 0-01:1023

Actually it looks not that sbp2 login fails but that ieee1394 is unable
to read the configuration ROM of the device.  Otherwise there would be a
"Node added: ..." message for the disk eventually.  Please confirm this by
$ ls /sys/bus/ieee1394/devices/

And the cause of this could for example be a programming issue in
ohci1394.  Could very well be that some assumptions in that driver are
violated if PAGE_SIZE != 4k.

Please also test asynchronous I/O with either gscanbus or firecontrol.
In gscanbus, just check if gscanbus is able to detect the node type and
to show the GUID etc. when you click on the icon.  Or if you can't
easily obtain gscanbus for openSUSE 11, start firecontrol instead and
issue the command
r . 0 0xfffff0000404 4
The result of this should be
31 33 39 34
This is assuming that the disk has the physical ID 0 like in your dmesg.
To test reading from the local node which is physical ID 1, use
r . 1 0xfffff0000404 4
or to address the local node independently of its actual physical ID:
r . . 0xfffff0000404 4
This would merely serve as a verification that you are using firecontrol
correctly. :-)

(I/O to and from the local node almost never touches the controller
hardware and hence works despite any potential ohci1394 bug.)

And lastly, I would be interested in learning how firewire-sbp2 --
firewire-core -- firewire-ohci behave on PPC64 + PAGE_SIZE = whatever.
Just recompile the kernel modules with CONFIG_FIREWIRE(_...) switched
on, unload ohci1394, load firewire-ohci, and enjoy.
-- 
Stefan Richter
-=====-==--= --=- =---=
http://arcgraph.de/sr/



