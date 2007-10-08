Message-ID: <470AB17B.9030605@s5r6.in-berlin.de>
Date: Tue, 09 Oct 2007 00:38:51 +0200
From: Stefan Richter <stefanr@s5r6.in-berlin.de>
MIME-Version: 1.0
Subject: Re: PATCH Re: Firewire locking problem
References: <b3998a500710080618t46eddf7ah7e64b3d297ff8218@mail.gmail.com>
	<20071008210029.GA19900@redhat.com>
	<470AAF27.2060105@s5r6.in-berlin.de>
In-Reply-To: <470AAF27.2060105@s5r6.in-berlin.de>
Content-Type: text/plain; charset=ISO-8859-1
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Jay Fenlason <fenlason@redhat.com>
Cc: fedora-test-list@redhat.com, linux1394-devel@lists.sourceforge.net

>>>   X/2522 is trying to acquire lock:
>>>    (&q->lock){++..}, at: [<c042671c>] __wake_up+0x15/0x42
>>>
>>>   but task is already holding lock:
>>>    (&q->lock){++..}, at: [<c042671c>] __wake_up+0x15/0x42
...
I wrote:
> How could q->lock be taken twice?  There are only two callers of
> wake_up_*(&client->wait); in the drivers:  fw-cdev.c::queue_event,
> called from fw-ohci's tasklet, and fw-cdev.c::wake_up_client, called
> from fw_device_cdev_remove, which is called from
> fw-device.c::fw_device_shutdown, which is called from a workqueue job.
> 
> I suspect what we are seeing here is the tasklet's wake-up overshadowing
> the workqueue's wake-up.

Hmm, but then that's impossible, because __wake_up takes the lock by
spin_lock_irqsave, i.e. disables IRQs and tasklets on its CPU.
-- 
Stefan Richter
-=====-=-=== =-=- -=--=
http://arcgraph.de/sr/



