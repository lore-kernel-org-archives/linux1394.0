Message-ID: <4C15FA71.1060602@ladisch.de>
Date: Mon, 14 Jun 2010 11:46:25 +0200
From: Clemens Ladisch <clemens@ladisch.de>
MIME-Version: 1.0
Subject: Re: firewire-cdev extensions: multiple iso contexts per fd
References: <20100511161302.GB11700@redhat.com>	<4BE99E10.9090203@s5r6.in-berlin.de>
	<20100511190400.GA17282@redhat.com> <4BEA5C30.5030202@ladisch.de>
	<4BEA6266.7060105@s5r6.in-berlin.de> <4BF10F08.20204@ladisch.de>
	<4C14C870.3040909@s5r6.in-berlin.de>
In-Reply-To: <4C14C870.3040909@s5r6.in-berlin.de>
Content-Type: text/plain; charset=us-ascii
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Stefan Richter <stefanr@s5r6.in-berlin.de>
Cc: linux1394-devel@lists.sourceforge.net, Jay Fenlason <fenlason@redhat.com>

Stefan Richter wrote:
> Regarding the open() part of the issue:  I suppose that multi-threaded
> application programs would want to maintain multiple fds anyway, i.e.
> separate fds for device control and iso resource management etc. on one
> hand and for each isochronous stream on the other hand, so that there
> are separate event queues/ event loops.  (But I am not a userspace
> programmer, so what do I know?)

It is a common pattern that a device file is opened only once because it
uses lots of resources or because the device can only be opened
exclusively.

The fw-cdev interface isn't supposed to be used this way, but this isn't
obvious from the documentation (in fact, both the CREATE_ISO_CONTEXT API
and its documentation are actively misleading).

> Now, what is the cost of ex Jay's, now Clemens', extensions to
> firewire-cdev to make iso context management more convenient to clients?
> 
>   - The "switch channel problem" would be addressed by patch 1/3 in this
>     thread, "firewire: cdev: allow destroying the iso context", if there
>     is no need to change the buffer size connected with this issue.
> 
>     This patch is simple and small, but incomplete:  It is prone to race
>     conditions, as commented earlier today.

I didn't bother fixing the races because context creation was already
racy, and both races would go away as a consequence of the following
patches.

Below is a patch to fix the creation race, in case the other patches
don't go in (or if you want a quick fix).

>   - The "serve multiple streams but all with a single fd" problem would
>     be addressed by patch 2/3 in this thread, "firewire: cdev: allow
>     multiple iso contexts".  Patch 3/3, "firewire: cdev: allow multiple
>     iso buffers" should be added too because a client would normally
>     not know beforehand the necessary total buffer size for all streams
>     that it is going to receive or transmit.
> 
>     These patches look complete and correct to me; they bring the bulk
>     of above mentioned +12% LOC.  They bring runtime costs due to
>     increased kernel text size and, more importantly, additional CPU
>     utilization --- especially CPU cache misses --- in the queue_iso
>     path:  Iso context instances need to be lookup up in the IDR,
>     iso buffer instances need to be looked up in the VMA.

The biggest thing I don't like about these patches is the amount of
locking and reference counting that happens, especially during iso
queueing.

I feel that the complexity of the code becomes too high, especially
because this complexity is not a consequence of the FireWire
architecture itself but of the abstraction that we choose to build
atop it.

> (Since Jay and Clemens went through the trouble of writing the patches,
> I guess they want them in.

I don't really have a big stake in them, and I like them less after
I've seen how they turned out.

> I guess others appreciate it too if a little addition to the kernel
> simplifies userspace application implementations.

Libraw1394 already works with multiple fds, and applications that use
their own code to access firewire-cdev directly probably might want to
be compatible with older kernels.


Regards,
Clemens


---8<-------------------------------------------------------------->8---
firewire: cdev: fix race in iso context creation

Protect the client's iso context pointer against a race that can happen
when more than one creation call is executed at the same time.

Signed-off-by: Clemens Ladisch <clemens@ladisch.de>
---
 drivers/firewire/core-cdev.c |   13 ++++++++-----
 1 files changed, 8 insertions(+), 5 deletions(-)

--- a/drivers/firewire/core-cdev.c
+++ b/drivers/firewire/core-cdev.c
@@ -866,10 +866,6 @@ static int ioctl_create_iso_context(stru
 	struct fw_cdev_create_iso_context *a = &arg->create_iso_context;
 	struct fw_iso_context *context;
 
-	/* We only support one context at this time. */
-	if (client->iso_context != NULL)
-		return -EBUSY;
-
 	if (a->channel > 63)
 		return -EINVAL;
 
@@ -894,10 +890,17 @@ static int ioctl_create_iso_context(stru
 	if (IS_ERR(context))
 		return PTR_ERR(context);
 
+	/* We only support one context at this time. */
+	spin_lock_irq(&client->lock);
+	if (client->iso_context != NULL) {
+		spin_unlock_irq(&client->lock);
+		fw_iso_context_destroy(context);
+		return -EBUSY;
+	}
 	client->iso_closure = a->closure;
 	client->iso_context = context;
+	spin_unlock_irq(&client->lock);
 
-	/* We only support one context at this time. */
 	a->handle = 0;
 
 	return 0;



