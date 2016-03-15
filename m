Date: Tue, 15 Mar 2016 01:34:44 +0100
From: Stefan Richter <stefanr@s5r6.in-berlin.de>
Subject: Re: [PATCH] firewire: fix updating node_id and generation during
	bus reset storm
Message-ID: <20160315013444.5241822b@kant>
In-Reply-To: <20160315004439.7c46d16e@kant>
References: <1449581912-30676-1-git-send-email-ralf.moder@hbm.com>
	<325B3E75D032E249BCDC6D4149AE6778123BFB2F@hbmdax11.hbm.com>
	<56E14220.7000208@mailbox.org> <20160315004439.7c46d16e@kant>
MIME-Version: 1.0
Content-Type: text/plain; charset=US-ASCII
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Ralf Moder <ralf.moder@mailbox.org>
Cc: linux1394-devel <linux1394-devel@lists.sourceforge.net>

On Mar 15 Stefan Richter wrote:
> Consequently, the fix should be that we no longer corrupt
> Dev1.node->device when we discard Dev2.  Something like this:
[...]

On top of that, we should revive an old device only with data from an
INITIALIZING temporary device. If the temporary device has already been
deleted (marked as GONE) before the lookup went into the card->lock
protected section, we should ignore it.

If the deletion was due to a discontinuous topology update, another even
newer fw_node instance with a respective new temporary fw_device will
appear and will cause the proper revival.

 drivers/firewire/core-device.c |    1 +
 1 file changed, 1 insertion(+)

--- a/drivers/firewire/core-device.c
+++ b/drivers/firewire/core-device.c
@@ -902,6 +902,7 @@ static int lookup_existing_device(struct
 	spin_lock_irq(&card->lock);  /* serialize node access */
 
 	if (memcmp(old->config_rom, new->config_rom, 6 * 4) == 0 &&
+	    atomic_read(&new->state) == FW_DEVICE_INITIALIZING &&
 	    atomic_cmpxchg(&old->state,
 			   FW_DEVICE_GONE,
 			   FW_DEVICE_RUNNING) == FW_DEVICE_GONE) {

Right now I am not sure whether we still need Stephan Gatzka's patch from
8 March 2014 which replaced the atomic_cmpxchg(...) == FW_DEVICE_GONE by
atomic_cmpxchg(...) == { either FW_DEVICE_GONE or FW_DEVICE_RUNNING }.
Need to think more about it.

Furthermore, I wrote on 9 March 2014 that there is "a small window
during which a preexisting child of the card with same GUID as the new
fw_device is not GONE or RUNNING but INITIALIZING.".  This window is
between device_add and atomic_cmpxchg in fw_device_init().  Not sure
whether this needs to be closed or not.
-- 
Stefan Richter
-======----- --== -====
http://arcgraph.de/sr/



