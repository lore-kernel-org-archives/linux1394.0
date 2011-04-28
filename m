From: "B.J. Buchalter" <bj@mhlabs.com>
Subject: Looping Isoch Programs?
Date: Thu, 28 Apr 2011 15:09:50 -0400
Message-Id: <F5C695A2-9A8C-4EDD-AEEA-1AE06857C232@mhlabs.com>
Mime-Version: 1.0 (Apple Message framework v1084)
Content-Type: text/plain; charset="us-ascii"
Content-Transfer-Encoding: quoted-printable
List-Id: <linux1394-devel.lists.sourceforge.net>
To: linux1394-devel@lists.sourceforge.net

Hi Folks,

So, I have been doing a little profiling on a test program that does Isoch =
transmission and reception.=20

My test program does not yet actually process the packet payloads.=20

I am finding that the overhead of adding packets to the running DMA program=
 is non-trivial.=20

Here is an oprofile run (note that this is with an interrupt per packet):

samples  %        image name               app name                 symbol =
name
69361    69.1991  vmlinux                  vmlinux                  default=
_idle
2626      2.6199  vmlinux                  vmlinux                  irq_han=
dler
2359      2.3535  vmlinux                  test_mh                  ohci_qu=
eue_iso
2064      2.0592  vmlinux                  test_mh                  schedule
847       0.8450  vmlinux                  vmlinux                  schedule
721       0.7193  vmlinux                  vmlinux                  __wake_=
up
551       0.5497  vmlinux                  vmlinux                  handle_=
IRQ_event
541       0.5397  vmlinux                  vmlinux                  context=
_tasklet
531       0.5298  vmlinux                  test_mh                  vector_=
swi
528       0.5268  busybox                  busybox                  /bin/bu=
sybox
392       0.3911  vmlinux                  vmlinux                  handle_=
ir_packet_per_buffer
...

Note that "ohci_queue_iso" (which, in this case is being used to queue pack=
ets for one isoch reception context) is using 2.35% of the machine (a singl=
e processor, 1 GHz ARM 7 part in this case).

2359      2.3535  vmlinux                  test_mh                  ohci_qu=
eue_iso

For my actual functioning application, I would expect to have at least 2 of=
 these going on, and perhaps more, which would equate to > 5% of the machin=
e just being used to update the DMA programs.

On other platforms, we have used a looping DMA program, so that once the DM=
A has been set up, we no longer need to queue packets at all; we just set u=
p a suitably sized ring, and the DMA program executes until it is turned of=
f.=20

I am writing to ask about the possibility of adding such a feature to the f=
irewire stack on linux.=20

It seems like the cleanest way to add such a thing would be to add another =
ioctl to tell the isoch context to loop from the end to the beginning. I su=
ppose there could be a way to use one of the topmost bits of the "payload l=
ength" field of the control field of fw_cdev_iso_packet to set a jump or lo=
op flag (AFAIK, the maximum isoch payload is much smaller that 65535 bytes,=
 so there should be one or two bits available that could be used for that).=
=20

>From my examination of the kernel code, ohci currently maintains a ring buf=
fer of descriptors, with an active and a free area, and the code actively r=
etires descriptors. In order to support looping, the descriptor would have =
to be reset and not retired. I need to read through that code a couple of m=
ore times, because it is not 100% clear to me yet exactly what it is doing.

Off the top of my head, it looks like a workable approach might be to add a=
 flag to "struct context" to indicate that the DMA is intended to loop, and=
 then to adjust the behavior of the context_tasklet and handle_it_packet an=
d handle_ir_packet_per_buffer to not retire packets, but rather reset the t=
ransfer_status so of he descriptor so that it can be reused.

Before I start working on this in earnest, I am wondering

1) Does anyone else see the value in this?
2) If I do the work, is it something that would be considered for inclusion?
3) Any suggestions as to how to best approach implementing this?

Best regards,

B.J.




