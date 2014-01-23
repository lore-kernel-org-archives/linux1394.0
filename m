Date: Thu, 23 Jan 2014 16:43:21 +0100
From: Remy Bruno <remy-fw@remy.trinnov.com>
Subject: Isochronous streaming with VT6315 OHCI
Message-ID: <20140123154321.GA1557@trinnov.com>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: quoted-printable
Content-Disposition: inline
List-Id: <linux1394-devel.lists.sourceforge.net>
To: linux1394-devel@lists.sourceforge.net

Hello,

First of all, I saw that the linux1394-user mailing list is quite
inactive, so I post this message here, I hope it's all right, otherwise,
I will post it there.

I'm having a problem for isochronous streaming to a dice using a VT6315
OHCI and the "new" kernel firewire stack. I say "new" because until
now, I was using the old one (ieee1394) with an older kernel, and
everything was going nice with this OHCI. But I have to switch kernel
now because of drivers that are only available on the latest kernels, so
I have to use the new juju stack. And with this stack, the streaming
locks completely on this OHCI when streaming sound at 96kHz.

In fact, the problems is more or less the same as this one:
http://comments.gmane.org/gmane.linux.kernel.firewire.user/4488
which does not seem to have been fixed.

Here is a more detailed description of the problem:
- botting up, I can do firewire async accesses without problems, and
  48kHz 16 channels sound streaming is OK too (even though I didn't do
  heavy tests at 48k)
- as soon as I try to stream at 96kHz 16 channels, the streaming stops
  almost immediately and then each firewire access (streaming at 48k or
  async request) blocks in the kernel (wchan is SyS_epoll_wait). Even a
  'CTRL+C' or 'kill -KILL' doesn't destroy the process (wchan then
  becomes fw_device_op_release) (see below for more info)
- I investigated a little bit in the kernel (I don't really know
  firewire and ohci internals, so I couldn't go really in depth) and
  what seems to happen is that the OHCI doesn't generate any IRQ any
  longer as soom as the problem arises, event not the AT-req IRQ (at
  least the kernel doesn't see any).
- as this same OHCI works apparently perfectly with the old ieee1394
  stack, I tried to compare what they do... but it is quite difficult so
  I couldn't go very far. I just saw that the old stack seemed to
  initialise some OHCI PCI registers more often so I tried to deactivate
  ctx->running in the new stack (just for trying, by commenting out its
  setting to 'true'), but without any visible effect.
- I tried to play with various "quirks" (QUIRK_CYCLE_TIMER, QUIRK_NO_MSI
  and QUIRK_IR_WAKE), but it didn't help.
- I also tried to deactivate acpi as suggested in the reference above, I
  also tried "pci=3Dnoapic", but all this didn't change this behavior
- the only way I found to recover is to reboot (firewire reset doesn't
  help, nor does "echo 1 > /sys/bus/pci/devices/XXX/reset")
- I could test the new stack (with the same software environment) on an
  older PCI board VT6306, and it works fine. Unfortunately, the VT6315
  is the only solution we have right now.

Now I'm stuck because I need to use the new kernel which unfortunately
doesn't provide the working ieee1394 stack any longer...

I saw in the above mentioned link that "The old driver stack would time
out even after missing AT-req IRQ, as would earlier versions of the
newer driver stack --- at the risk of races with transaction completion
though."... I would be quite interested to test the "earlier" behavior
of the new stack, because getting the "risk of races with transaction
completion" is for me far more preferable than having nothing working
and getting all the stack locked-up.

Also, the strange thing is that I really don't see the least clue of a
problem with the ieee1394 stack. No log in the kernel, no streaming that
I have to restart because it stopped.

I can do some development, so any kind of help that can put me on some
tracks would be very welcome! I will share my findings of course. I
would of course also accept hints that could allow me to integrate the
old stack in a new kernel! :-)

More tech info below, tell me if I forgot some.

Best regards,
R=C3=A9my Bruno


Here is what I get after running our app "firewire" (command line app
wrapper to libraw1394) after it blocks doing a firewire async read
request (and after a CTRL+C), when doing "echo w > /proc/sysrq-trigger":

2014/01/23-15:58:18.653 <6>firewire        D c1b81b00     0  2646   2641 0x=
00000006
2014/01/23-15:58:18.653 <4> f521bd94 00000046 c1981640 c1b81b00 00000000 00=
000001 00000000 f68f9840
2014/01/23-15:58:18.653 <4>f521bd00: f66144c4 c197f440 c1b88d40 00000000 c1=
841840 33c95203 00000bb5 c1841840
2014/01/23-15:58:18.653 <4>f521bd20: c183b000 c1740880 f6614030 c1841840 36=
3d8155 00000000 f6614030 f521bd50
2014/01/23-15:58:18.653 <4>Call Trace:
2014/01/23-15:58:18.653 <4> [<c10884cc>] ? __lock_is_held+0x3c/0x50
2014/01/23-15:58:18.653 <4> [<c154b462>] ? _raw_spin_unlock_irq+0x22/0x50
2014/01/23-15:58:18.653 <4> [<c108dc7c>] ? trace_hardirqs_on_caller+0xec/0x=
1b0
2014/01/23-15:58:18.653 <4> [<f8561fb0>] ? ioctl_get_speed+0x10/0x10 [firew=
ire_core]
2014/01/23-15:58:18.653 <4> [<c1549c8e>] schedule+0x1e/0x50
2014/01/23-15:58:18.653 <4> [<f8562255>] fw_device_op_release+0x135/0x1d0 [=
firewire_core]
2014/01/23-15:58:18.653 <4> [<c10592d0>] ? wake_up_bit+0x30/0x30
2014/01/23-15:58:18.653 <4> [<c10f4c28>] __fput+0x88/0x1e0
2014/01/23-15:58:18.653 <4> [<c10f4db8>] ____fput+0x8/0x10
2014/01/23-15:58:18.653 <4> [<c10559c1>] task_work_run+0x91/0xb0
2014/01/23-15:58:18.653 <4> [<c103c85d>] do_exit+0x20d/0x950
2014/01/23-15:58:18.653 <4> [<c154b462>] ? _raw_spin_unlock_irq+0x22/0x50
2014/01/23-15:58:18.653 <4> [<c108dc7c>] ? trace_hardirqs_on_caller+0xec/0x=
1b0
2014/01/23-15:58:18.653 <4> [<c103d099>] do_group_exit+0x39/0xa0
2014/01/23-15:58:18.653 <4> [<c108dd4b>] ? trace_hardirqs_on+0xb/0x10
2014/01/23-15:58:18.653 <4> [<c1048947>] get_signal_to_deliver+0x197/0x740
2014/01/23-15:58:18.653 <4> [<c10018a7>] do_signal+0x37/0x990
2014/01/23-15:58:18.653 <4> [<c154b4e5>] ? _raw_spin_unlock_irqrestore+0x55=
/0x70
2014/01/23-15:58:18.653 <4> [<c108dc7c>] ? trace_hardirqs_on_caller+0xec/0x=
1b0
2014/01/23-15:58:18.653 <4> [<c154b4c9>] ? _raw_spin_unlock_irqrestore+0x39=
/0x70
2014/01/23-15:58:18.653 <4> [<c1131793>] ? SyS_epoll_wait+0x263/0x3e0
2014/01/23-15:58:18.653 <4> [<c154b9b4>] ? work_notifysig+0x11/0x31
2014/01/23-15:58:18.653 <4> [<c108dc7c>] ? trace_hardirqs_on_caller+0xec/0x=
1b0
2014/01/23-15:58:18.653 <4> [<c1103f45>] ? SyS_ioctl+0x45/0x80
2014/01/23-15:58:18.653 <4> [<c1002255>] do_notify_resume+0x55/0x70
2014/01/23-15:58:18.653 <4> [<c154b9cc>] work_notifysig+0x29/0x31

Motherbord:
# cat /sys/class/dmi/id/board_name
DH61DL

# lspci=20=20=20
00:00.0 Host bridge: Intel Corporation Xeon E3-1200 v2/3rd Gen Core process=
or DRAM Controller (rev 09)
(...)
03:00.0 FireWire (IEEE 1394): VIA Technologies, Inc. VT6315 Series Firewire=
 Controller (rev 01)

# lspci -n
(...)
03:00.0 0c00: 1106:3403 (rev 01)

Kernel is 3.11.10


--=20
R=C3=A9my BRUNO
Trinnov Audio
remy.bruno@trinnov.com / http://www.trinnov.com
2 avenue de l'Europe,  94360 Bry sur Marne,  France
Tel: +33 (0)1 47 06 61 37
Mob: +33 (0)6 83 04 01 31



