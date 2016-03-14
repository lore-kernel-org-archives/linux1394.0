Date: Tue, 15 Mar 2016 00:44:39 +0100
From: Stefan Richter <stefanr@s5r6.in-berlin.de>
Subject: Re: [PATCH] firewire: fix updating node_id and generation during
	bus reset storm
Message-ID: <20160315004439.7c46d16e@kant>
In-Reply-To: <56E14220.7000208@mailbox.org>
References: <1449581912-30676-1-git-send-email-ralf.moder@hbm.com>
	<325B3E75D032E249BCDC6D4149AE6778123BFB2F@hbmdax11.hbm.com>
	<56E14220.7000208@mailbox.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=US-ASCII
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Ralf Moder <ralf.moder@mailbox.org>
Cc: linux1394-devel <linux1394-devel@lists.sourceforge.net>

On Mar 10 Ralf Moder wrote:
> Stefan,
> 
> did you have already times to look at our patch below? What do you think
> about our solution?
> 
> Regards
> 
> Ralf Moder
> 
> Am 10.03.2016 um 10:38 schrieb Moder, Ralf:
> >  
> >> -----Original Message-----
> >> From: Ralf Moder [mailto:ralf.moder@hbm.com]
> >> Sent: Tuesday, December 08, 2015 2:39 PM
> >> To: linux1394-devel@lists.sourceforge.net
> >> Cc: stefanr@s5r6.in-berlin.de; Moder, Ralf; Ralf Moder; Mario Molitor
> >> Subject: [PATCH] firewire: fix updating node_id and generation during bus
> >> reset storm
> >>
> >> In the case of a busreset storm it may happen that two or more
> >> fw_devices are created, all pointing to the same node. In rare cases
> >> it is possible, that one of these devices is revived before the release
> >> of the other devices has finished (fw_device_release has not been
> >> called). But during release (fw_device_release) the pointer of the
> >> node to its associated device is set to NULL
> >> (device->node->data = NULL;).
> >>
> >> Now, when a FW_NODE_UPDATED event (in
> >> case of a bus reset) is generated for this node, checking the node
> >> pointer to its fw_device fails and nor the node_id neither the
> >> generation for the device and hischilds (which still exists) are being
> >> updated. The solution to this problem is creating a new fw_device with
> >> "goto create;" (in case of FW_NODE_UPDATED and node-pointer to
> >> device == NULL). In fw_device_init the old fw_device is now revived,
> >> the node gets its pointer to fw_device again and node_id and generation
> >> (for this fw_device and his children) are brought up to date.
> >>
> >> Signed-off-by: Ralf Moder <muadib1968@mailbox.org>
> >> Signed-off-by: Mario Molitor <mario.molitor@email.de>
> >> ---
> >> drivers/firewire/core-device.c | 2 +-
> >> 1 file changed, 1 insertion(+), 1 deletion(-)
> >>
> >> diff --git a/drivers/firewire/core-device.c b/drivers/firewire/core-device.c
> >> index f9e3aee..cb4c3d5 100644
> >> --- a/drivers/firewire/core-device.c
> >> +++ b/drivers/firewire/core-device.c
> >> @@ -1288,7 +1288,7 @@ void fw_node_event(struct fw_card *card, struct
> >> fw_node *node, int event)
> >> 	case FW_NODE_UPDATED:
> >> 		device = node->data;
> >> 		if (device == NULL)
> >> -			break;
> >> +			goto create;
> >>
> >> 		device->node_id = node->node_id;
> >> 		smp_wmb();  /* update node_id before generation */
> >> --
> >> 1.9.1

Ralf,

first of all, thank you for the patch submission.  I am very sorry to
having not responded in a timely manner.

A question:  Are you using this patch on top of otherwise unmodified
upstream firewire driver code, or are you in addition using Stephan
Gatzka's patch "Revive existing device even if its still running." from
8 March 2014, <1394271824-8802-1-git-send-email-stephan.gatzka@gmail.com>,
or some other modification of this code?

Back to your patch:  I only had a superficial look at it in December and
then let it sit in my inbox with a flag on it.  I now looked once more
at it, and at the surrounding code in core-device.c and core-topology.c
and some of its history, and at my response to Stephan's patch on 9 March
2014, <20140309032515.2369d781@stein>.

Here is what I think currently:

  - Let Dev1 be an old fw_device instance which was "gone", but found in
    lookup_existing_device() to be "revived".

    Dev2 is a new fw_device instance which was just created in an
    FW_NODE_CREATE event.  It served the purpose of a temporary store for
    Config ROM download, but then lookup_existing_device() found that Dev1
    Dev2 represent identical hardware.

    Node1 was the fw_node instance which was originally referred to by
    Dev1.  I.e. Dev1.node == &Node1 and Node1.data == &Dev1 before
    lookup_existing_device() happened.

    Node2 was the fw_node instance which experienced the FW_NODE_CREATE
    event which caused Dev2 to be created.  I.e. Dev2.node == &Node2 and
    Node2.data == &Dev2 before lookup_existing_device() happened.

  - Due to the match in lookup_existing_device(), Dev1 shall take Dev2's
    place, possibly bringing Dev1's bindings to high-level kernel drivers
    or to userspace drivers with it.

  - Dev1 shall from now on refer to Node2.  I.e. Dev1.node = &Node2.

    fw_node instances are reference counted.  Dev2's reference of Node2 is
    simply moved over to Dev1.  (Equivalently we could do a fw_node_get for
    Dev1's future reference to Node2 and a fw_node_put for Dev2's past
    reference to Node2.)

  - Vice versa, Node2 shall refer to Dev1 from now on, so that subsequent
    evens such as FW_NODE_UPDATED, FW_NODE_INITIATED_RESET,
    FW_NODE_LINK_OFF etc. will affect Dev1.  I.e. Node2.data = &Dev1.

    Importantly, this needs to stay this way for as long as Dev1 isn't
    being finally shut down.

  - The reference to Node1 which Dev1 previously held needs to be dropped,
    so that we don't leak memory.

  - From now on, it doesn't really matter where Dev2.node points to.
    Except that Dev2 is being freed by means of fw_device_release which
    has, as you pointed out, side effects on fw_device.node.

    If Node1 and Node2 are different instances, then all seems well with
    the current code.  It uses fw_device_release on Dev2 as a way to drop
    Node1.

    But Node1 and Node2 can in fact be the very same instance.  And this
    is (among other issues) what I overlooked when I wrote the
    device-reviving code.  If &Node1 == &Node2, then fw_device_release on
    Dev2 corrupts Dev1.node->device.

Consequently, the fix should be that we no longer corrupt
Dev1.node->device when we discard Dev2.  Something like this:

 drivers/firewire/core-device.c |   25 ++++++++++++++++---------
 1 file changed, 16 insertions(+), 9 deletions(-)

--- a/drivers/firewire/core-device.c
+++ b/drivers/firewire/core-device.c
@@ -892,6 +892,7 @@ static int lookup_existing_device(struct
 	struct fw_device *old = fw_device(dev);
 	struct fw_device *new = data;
 	struct fw_card *card = new->card;
+	struct fw_node *current_node;
 	int match = 0;
 
 	if (!is_fw_device(dev))
@@ -904,14 +905,17 @@ static int lookup_existing_device(struct
 	    atomic_cmpxchg(&old->state,
 			   FW_DEVICE_GONE,
 			   FW_DEVICE_RUNNING) == FW_DEVICE_GONE) {
-		struct fw_node *current_node = new->node;
-		struct fw_node *obsolete_node = old->node;
-
-		new->node = obsolete_node;
-		new->node->data = new;
-		old->node = current_node;
-		old->node->data = old;
-
+		/*
+		 * 'old' gives up its reference to its previous node.
+		 * 'new' hands its reference to the current node over to 'old'.
+		 */
+		fw_node_put(old->node);
+		old->node = current_node = new->node;
+		current_node->data = old;
+
+		/*
+		 * Make 'old' operational again.
+		 */
 		old->max_speed = new->max_speed;
 		old->node_id = current_node->node_id;
 		smp_wmb();  /* update node_id before generation */
@@ -1030,7 +1034,10 @@ static void fw_device_init(struct work_s
 					device, lookup_existing_device);
 	if (revived_dev) {
 		put_device(revived_dev);
-		fw_device_release(&device->device);
+
+		kfree(device->config_rom);
+		kfree(device);
+		fw_card_put(card);
 
 		return;
 	}

What do you think?

Apropos bus reset storms:  Whenever reading the Config ROM fails for
whatever reason, we increment device->config_rom_retries and give up at
MAX_RETRIES.  This is done regardless whether the failure is due to
unresponsive link layer or due to bus resets.  Shouldn't we rather keep
retrying over bus resets indefinitely?

(A bus reset will be obvious in case that the read transaction terminates
with RCODE_GENERATION.  But it could also terminate with RCODE_CANCELLED,
which is indistinguishable from a termination due to time-out.  Hence,
rather than making device->config_rom_retries counting dependent on the
rcode, we could for example reset device->config_rom_retries in
fw_node_event().)
-- 
Stefan Richter
-======----- --== -===-
http://arcgraph.de/sr/



