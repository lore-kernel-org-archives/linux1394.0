From: Philippe =?ISO-8859-15?Q?Gramoull=E9?= <philippe.gramoulle@mmania.com>
Subject: Re: 2.5.67-mm3: Bad: scheduling while atomic with IEEE1394 then
 hard freeze ( lockup on CPU0)
Message-Id: <20030417102113.771073ef.philippe.gramoulle@mmania.com>
In-Reply-To: <1050545614.13844.23.camel@localhost.localdomain>
References: <20030416000501.342c216f.philippe.gramoulle@mmania.com>
	<20030415160530.2520c61c.akpm@digeo.com>
	<20030416004933.GI16706@phunnypharm.org>
	<20030416184528.19c20372.philippe.gramoulle@mmania.com>
	<1050514375.589.1843.camel@stevek>
	<20030417003031.2b603167.philippe.gramoulle@mmania.com>
	<1050536111.1899.2246.camel@stevek>
	<20030417015209.1da13235.philippe.gramoulle@mmania.com>
	<1050541342.1903.2387.camel@stevek>
	<1050541758.1899.2394.camel@stevek>
	<20030417033206.14a82a15.philippe.gramoulle@mmania.com>
	<1050544059.13844.8.camel@localhost.localdomain>
	<1050545614.13844.23.camel@localhost.localdomain>
Mime-Version: 1.0
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Thu Apr 17 01:23:04 2003
Content-Type: text/plain; charset="ISO-8859-15"
Content-Transfer-Encoding: quoted-printable
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Steve Kinneberg <kberg@pobox.com>
Cc: Steve Kinneberg <kinnebergsteve@acmsystems.com>, Ben Collins <bcollins@debian.org>, linux1394 <linux1394-devel@lists.sourceforge.net>

Hi Steve

Yes ! it works now with your pach applied ;o)
(it doesn't with a plain r868 SVN checkout)

I'm now able to capture DV files through dvgrab just fine.

Here are messages from the logs as i insert the ieee1394,ohci1394,raw1394 a=
nd dv1394 modules:

ohci1394: $Rev: 866 $ Ben Collins <bcollins@debian.org>
ohci1394_0: OHCI-1394 1.0 (PCI): IRQ=3D[16]  MMIO=3D[fbeff800-fbefffff]  Ma=
x Packet=3D[2048]
ieee1394: Host added: ID:BUS[0-00:1023]  GUID[805b0600c5468700]
raw1394: /dev/raw1394 device initialized
dv1394: dv1394_init() OK on ID 0
dv1394: dv1394_init() OK on ID 1
dv1394: dv1394_init() OK on ID 2
dv1394: dv1394_init() OK on ID 3

And here as i turn the DV cam on:

ohci1394_0: SelfID received, but NodeID invalid (probably new bus reset occ=
urred): 0800FFC0
ohci1394_0: SelfID received, but NodeID invalid (probably new bus reset occ=
urred): 0800FFC0
ieee1394: Host is IRM but not root, resetting
ohci1394_0: SelfID received, but NodeID invalid (probably new bus reset occ=
urred): 0800FFC0
ieee1394: Remote root is not IRM capable, resetting...
ieee1394: Sending PHY configuration packet (I hope)...
ohci1394_0: SelfID received, but NodeID invalid (probably new bus reset occ=
urred): 0800FFC0
ieee1394: Node added: ID:BUS[0-00:1023]  GUID[0000850000680bc2]
ieee1394: Node 00:1023 changed to 01:1023
ieee1394: unsolicited response packet received - np
ieee1394: contents: ffc11920 ffc07000 00000000 84112149

But i still have the "bad: atomic while scheduling!" message when i rmmod t=
he ohci1394 module
( SVN version on r868 )

bad: scheduling while atomic!
Call Trace:
[schedule+1339/1344] schedule+0x53b/0x540
[try_to_wake_up+594/928] try_to_wake_up+0x252/0x3a0
[wait_for_completion+157/240] wait_for_completion+0x9d/0xf0
[default_wake_function+0/32] default_wake_function+0x0/0x20
[default_wake_function+0/32] default_wake_function+0x0/0x20
[kill_proc_info+116/128] kill_proc_info+0x74/0x80
[<e0b8500b>] nodemgr_remove_host+0x8b/0x100 [ieee1394]
[<e0b80916>] highlevel_remove_host+0x66/0x70 [ieee1394]
[<e0b0e688>] ohci1394_pci_driver+0x28/0xa0 [ohci1394]
[<e0b80269>] hpsb_remove_host+0x29/0x80 [ieee1394]
[<e0b0e688>] ohci1394_pci_driver+0x28/0xa0 [ohci1394]
[<e0b0b84e>] ohci1394_pci_remove+0x3e/0x160 [ohci1394]
[pci_device_remove+54/64] pci_device_remove+0x36/0x40
[device_release_driver+102/112] device_release_driver+0x66/0x70
[<e0b0e6dc>] ohci1394_pci_driver+0x7c/0xa0 [ohci1394]
[<e0b0e6dc>] ohci1394_pci_driver+0x7c/0xa0 [ohci1394]
[driver_detach+43/64] driver_detach+0x2b/0x40
[<e0b0e688>] ohci1394_pci_driver+0x28/0xa0 [ohci1394]
[bus_remove_driver+60/128] bus_remove_driver+0x3c/0x80
[<e0b0e688>] ohci1394_pci_driver+0x28/0xa0 [ohci1394]
[<e0b0e688>] ohci1394_pci_driver+0x28/0xa0 [ohci1394]
[driver_unregister+20/42] driver_unregister+0x14/0x2a
[<e0b0e688>] ohci1394_pci_driver+0x28/0xa0 [ohci1394]
[<e0b0e700>] +0x0/0x100 [ohci1394]
[<e0b0bcf2>] +0x12/0x20 [ohci1394]
[<e0b0e688>] ohci1394_pci_driver+0x28/0xa0 [ohci1394]
[sys_delete_module+420/480] sys_delete_module+0x1a4/0x1e0
[<e0b0e700>] +0x0/0x100 [ohci1394]
[sys_munmap+68/112] sys_munmap+0x44/0x70
[syscall_call+7/11] syscall_call+0x7/0xb

Thanks,

Philippe

--

Philippe Gramoull=E9
philippe.gramoulle@mmania.com
Lycos Europe - NOC France


On 16 Apr 2003 19:13:34 -0700
Steve Kinneberg <kberg@pobox.com> wrote:

  | Ok, I've got a patch that compiles now with my copy of 2.5.67.=20
  | (Hopefully, I can wipe the egg off my face now.)
  |=20
  |=20
  | On Wed, 2003-04-16 at 18:47, Steve Kinneberg wrote:
  | > Sorry, that hack is too screwed up (that's what happens when I rush a=
nd
  | > don't try things out).  I'll try to get one out that actually compiles
  | > later (maybe tomorrow).
  | >=20
  |=20
  | Thanks for giving this a try.
  |=20
  | Steve Kinneberg
  |=20



