Message-ID: <4C230E5D.7010907@s5r6.in-berlin.de>
Date: Thu, 24 Jun 2010 09:50:53 +0200
From: Stefan Richter <stefanr@s5r6.in-berlin.de>
MIME-Version: 1.0
Subject: Re: Where are fw_read()/fw_write()?
References: <87tyosx6ig.fsf@gmail.com>
In-Reply-To: <87tyosx6ig.fsf@gmail.com>
Content-Type: text/plain; charset=ISO-8859-1
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Ben Gamari <bgamari.foss@gmail.com>
Cc: linux1394 <linux1394-devel@lists.sourceforge.net>

Ben Gamari wrote:
> I'm working on a driver for a Firewire industrial camera with an
> uncommon protocol.

First of all, do you need a kernel driver at all?  A userspace driver
could be more convenient to develop.  AFAICT, a kernel driver is only
needed if you want to provide a v4l2 interface.

But to your questions:

> While perusing the 2.6.34 source, I found that there
> is not a single driver that finds the need to do synchronous device
> I/O.

Sure there are drivers which do "synchronous asynchronous" I/O:  The
core itself in its device probe, bus management, and isochronous
resource management related functions; firewire-sbp2 when it configures
a time-out CSR and in its agent reset; firedtv (in
drivers/media/dvb/firewire/) for the initiation of FCP transactions and
for read and lock operations on plug registers.  They all do it via
core-transaction.c's fw_run_transaction().

[We do not provide the same as fw_run_transaction() to userspace drivers
though.  Userspace needs to wrap around the pair of asynchronous
send-request ioctl() and response-received event read() itself.]

> Judging by the comments in drivers/firewire/core-transaction.c
> (line 275), it seems there should be fw_read() and fw_write() functions
> to drive the low-level transaction mechanisms for me. Strangely, these
> functions are nowhere to be found? Is this an oversight? Should I just
> open-code synchronous I/O in my driver?

The comment on fw_send_request() is hopelessly outdated and wrong.  I am
surprised myself to find sentences like "internal errors set errno" in
it. :-)  fw_read(), fw_write(), fw_lock() never existed, at least not
after these drivers were submitted for inclusion into the 2.6.22 kernel.

Due to fw_run_transaction() you don't need to open-code the waiting for
transaction completion.  But you still need to open-code things like
tcode (simple), and generation and node ID (not as simple because you
need to access these two with a memory barrier between).

drivers/media/dvb/firewire/firedtv-fw.c might be worth a look.  It
happens to implement fw_read/ fw_write/ fw_lock-like wrappers.  But it
only does so in order to work not only with firewire-core but also with
ieee1394, hence there is an additional layer of abstraction in firedtv.
This driver-internal abstraction will be removed though after the
ieee1394 stack was removed from the mainline.
-- 
Stefan Richter
-=====-==-=- -==- ==---
http://arcgraph.de/sr/



