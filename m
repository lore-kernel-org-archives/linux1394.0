From: Gregory Heinrich <heinricg@esiee.fr>
MIME-Version: 1.0
Subject: IRQ problem on my ohci-ieee1394 =?iso-8859-1?q?adapter=3F?=
In-Reply-To: <E1APlUV-0002tu-00@sc8-sf-list2.sourceforge.net>
Message-Id: <20031128163324.6236749BD9@mail.esiee.fr>
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Fri Nov 28 08:34:03 2003
Content-Type: text/plain; charset="iso-8859-1"
Content-Transfer-Encoding: quoted-printable
List-Id: <linux1394-devel.lists.sourceforge.net>
To: linux1394-devel@lists.sourceforge.net

Hi all,
I've got a very strange problem on my ohci1394 adapter (SiS board on a
laptop). The trouble seems to be IRQ related.
My problem was that I didn't receive response packets. I noticed that
the driver received response packets only when I kept moving my USB
mouse. So I had a look at /proc/interrupts and got this:

           CPU0=20=20=20=20=20=20=20
  0:     798830          XT-PIC  timer
  1:       2594          XT-PIC  keyboard
  2:          0          XT-PIC  cascade
  5:          0          XT-PIC  usb-ohci
10:    2864556          XT-PIC  usb-ohci, eth0, SiS 7012, ohci1394
12:        316          XT-PIC  PS/2 Mouse
14:      39262          XT-PIC  ide0
15:          4          XT-PIC  ide1
NMI:          0=20
ERR:          0

apparently, the usb and 1394 adapters share the same interrupt, which
can explain why moving my mouse has an impact on my 1394 adapter.
First, I thought that the USB was getting hold of all interrupts and
not passing them to other devices. So I removed USB support and
compiled ohci1394 in the kernel rather than as a module, so I got this
in /proc/interrupts:

           CPU0
[...]
10:       5538          XT-PIC  ohci1394, eth0, SiS 7012
[...]

I had the same problem: response packets didn't seem to reach my 1394
card (or so it looked in the dmesg logs). I then noticed that pinging
the eth had the same effect as moving my USB mouse: packets arrived
one by one as ping packets arrived.
However, I noticed that request packets were received ok, but did not
appear in the dmesg log.

do you know how I could fix that? have any of you had similar problems
before?

Thanks for your attention,
Greg.




