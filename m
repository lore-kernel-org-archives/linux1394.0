Message-ID: <45D485B8.7000704@s5r6.in-berlin.de>
Date: Thu, 15 Feb 2007 17:09:28 +0100
From: Stefan Richter <stefanr@s5r6.in-berlin.de>
MIME-Version: 1.0
Subject: Re: ohci1394: Howto getting isochronous receive to work with 1394b
	(fw800)?
References: <45D46B1D.6020003@jenoptik.com>
In-Reply-To: <45D46B1D.6020003@jenoptik.com>
Content-Type: text/plain; charset=us-ascii
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Christian Steineck <christian.steineck@jenoptik.com>
Cc: linux1394-devel@lists.sourceforge.net

> Can someone help me with this issue. Why is there a 
> maximum packet size of PAGE_SIZE (4KB) and what must be done to break 
> this limitation.

Would you enter this as a bug at bugzilla.kernel.org? Thanks.

BTW, the bug not even limited to 1394b. 1394a already allows a payload
of 4 kB, which together with iso packet headers exceeds ohci1394's
buffer size limitation if PAGE_SIZE is 4 kB.

The reason is AFAIU "merely" due to simplified buffer handling in
ohci1394. Maybe video1394, dv1394, and/or raw1394 rely on this
assumption too but I haven't checked.

Possible temporary workaround: Split a stream on one channel into two
streams, of course on different channels. Split payloads on the sender
side, reassemble them on the receiver side. < /me ducks and runs.>

What has to be done: I don't know exactly. Rework ohci1394's iso buffer
management and maybe setup of IR/IT DMA programs; check if the upper
layer drivers are affected.

Who and when: Jody (McIntyre) wanted to look into the issue but didn't
get time to do so before he left 1394 driver maintenance. I always
ignored all the isochronous parts of the drivers, therefore I won't be
able to fix it soon. Juju's iso part isn't complete yet. I'm certain
Kristian is aware of ohci1394's limitation and I hope he avoids this
problem in Juju right from the start. However I would welcome if this
could be fixed in mainline's 1394 drivers too.

In fact, my current plan is that I will work on all currently open
bugzilla bugs concerning mainline's 1394 drivers regardless how fast or
slow Juju is progressing towards being considered for inclusion into
mainline (whatever the criterias for that might be). In parallel I will
check what Kristian is doing as far as I comprehend what he is doing and
as far as I have hardware and time to do runtime checks. To get things
done quicker, everybody is welcome to contribute with bug reports,
testing of fixes, writing fixes for mainline's drivers, or testing Juju
or even actively develop for Juju. (Of course it's for Kristian to
decide on acceptance of code contributions to Juju.)

- Stefan Richter



