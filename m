From: Ben Gamari <bgamari.foss@gmail.com>
Subject: Re: Where are fw_read()/fw_write()?
In-Reply-To: <4C230E5D.7010907@s5r6.in-berlin.de>
References: <87tyosx6ig.fsf@gmail.com> <4C230E5D.7010907@s5r6.in-berlin.de>
Date: Thu, 24 Jun 2010 12:27:24 -0400
Message-ID: <87bpb09z0z.fsf@gmail.com>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Transfer-Encoding: 8bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Stefan Richter <stefanr@s5r6.in-berlin.de>
Cc: linux1394 <linux1394-devel@lists.sourceforge.net>

On Thu, 24 Jun 2010 09:50:53 +0200, Stefan Richter <stefanr@s5r6.in-berlin.de> wrote:
> Ben Gamari wrote:
> > I'm working on a driver for a Firewire industrial camera with an
> > uncommon protocol.
> 
> First of all, do you need a kernel driver at all?  A userspace driver
> could be more convenient to develop.  AFAICT, a kernel driver is only
> needed if you want to provide a v4l2 interface.
> 
Honestly, I would prefer to work in the user space. That being said, the
camera wants to write data directly into the hosts physical memory (at
least according to the information I currently have from the
vendor). So, it seems I would need to have some kernel mode component so
I have pin a buffer in physical memory (would mlock allow me to do this
from user-space? I'd still need a way to look up the physical address of
the buffer though).

> But to your questions:
> 
> > While perusing the 2.6.34 source, I found that there
> > is not a single driver that finds the need to do synchronous device
> > I/O.
> 
> Sure there are drivers which do "synchronous asynchronous" I/O:  The
> core itself in its device probe, bus management, and isochronous
> resource management related functions; firewire-sbp2 when it configures
> a time-out CSR and in its agent reset; firedtv (in
> drivers/media/dvb/firewire/) for the initiation of FCP transactions and
> for read and lock operations on plug registers.  They all do it via
> core-transaction.c's fw_run_transaction().
> 
Ahh, fair enough. I saw the example in sbp2 using fw_send_request() for
async IO but missed the example of fw_run_transaction(). Thanks!

> [We do not provide the same as fw_run_transaction() to userspace drivers
> though.  Userspace needs to wrap around the pair of asynchronous
> send-request ioctl() and response-received event read() itself.]
> 
> > Judging by the comments in drivers/firewire/core-transaction.c
> > (line 275), it seems there should be fw_read() and fw_write() functions
> > to drive the low-level transaction mechanisms for me. Strangely, these
> > functions are nowhere to be found? Is this an oversight? Should I just
> > open-code synchronous I/O in my driver?
> 
> The comment on fw_send_request() is hopelessly outdated and wrong.  I am
> surprised myself to find sentences like "internal errors set errno" in
> it. :-)  fw_read(), fw_write(), fw_lock() never existed, at least not
> after these drivers were submitted for inclusion into the 2.6.22 kernel.
> 
Might be good to correct these comments. It's pretty frustrating to find
references to non-existent code.

> Due to fw_run_transaction() you don't need to open-code the waiting for
> transaction completion.  But you still need to open-code things like
> tcode (simple), and generation and node ID (not as simple because you
> need to access these two with a memory barrier between).
> 
Excellent. I see the example in firedtv-fw.c. Thanks again!

> drivers/media/dvb/firewire/firedtv-fw.c might be worth a look.  It
> happens to implement fw_read/ fw_write/ fw_lock-like wrappers.  But it
> only does so in order to work not only with firewire-core but also with
> ieee1394, hence there is an additional layer of abstraction in firedtv.
> This driver-internal abstraction will be removed though after the
> ieee1394 stack was removed from the mainline.
>
Alright. Despite the abstraction, it's still pretty clear what I need to
do.

That being said, do you see any way to make a user-mode driver
work. That is obviously preferable to working in kernel mode. I was
thinking of writing a thin wrapper module to do the physical memory
allocation on my behalf, then writing the logic of the driver in
user-mode, but that seems very hack-ish and if I'm going to work in
kernel mode at all, I may as well do it the right way.

The device register description (i.e. header file) I have mentions
isochronous transfers a few times, but in my correspondence with the
vendor use of this mode hasn't once been mentioned. In the event that
isochronous code works, this would definitely be the preferred mode of
usage, since then I could simply write the driver on top of libraw1394.

- Ben



