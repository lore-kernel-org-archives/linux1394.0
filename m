From: martinvseverdingen@gmx.net
MIME-Version: 1.0
Subject: complete crash with SMP
Message-ID: <20464.1100516962@www22.gmx.net>
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Mon Nov 15 03:10:04 2004
Content-Type: text/plain; charset="us-ascii"
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: linux1394-devel@lists.sourceforge.net

Hi,

recently I found a big problem when using SMP. I have got a firewire device
that's
communicating via Raw1394 and libraw. We are using only asynchronous
transfers. Everything works pretty fine on a UP-machine. The kernel version
doesn't really matter,
since the calls to raw1394 are pretty much basic stuff.
The async-packages are transfered by the ARM-feature to the user space. Now
we did some testing on a SMP machine and realized the following problem. In
the error case, that means if the user programm crashes (hopefully only
while development ;), the complete machine skrews. I can't even do a ktrace
nor do enough debugging output. So I tried to 
debug the kernel-mode driver. It seems like the bug comes directly from
ohci1394.o, but   this is almost impossible since the ohci doesn't
communicate with the user space. There is one more weirdiness thing. My
user-space programm doesn't called any iterate_loop function in this case.
That's pretty weird. I found out that only a write request from a node is
enough to send the PC to this crash. When I stop all the devices before I
close the application everything works. But if there are still sending
packages the ieee1394-stack crashes. I can't even imagine where the user
space process may influence the behaviour of the kernel space.
The crash is mostly (exessive debugging) in ohci1394.c:
...
ohci1394: fw-host-0: IntEvent: 0000010
ohci1394: fw-host-0: Got RQPktinterrupt status=0x00008451
ohci1394: fw-host-0: Single packet rcv'd
--> crash!

I've seen split when I use 2 devices, too.

I am pretty much lost right now. Does anyone saw such behaviour and does
anyone know a solution for this problem?

Thank you
Martin

PS.: I though Daniel Drake's copy_from_user Patch may help unfortunately it
didn't .... since the read() isn't called by the loop_iterate function. 



