Date: Thu, 5 Jun 2008 11:31:31 -0400
From: Jay Fenlason <fenlason@redhat.com>
Subject: [patch] firewire: Try #2: add support for ISO resource management
Message-ID: <20080605153131.GA24375@redhat.com>
Mime-Version: 1.0
Content-Type: multipart/mixed; boundary="8t9RHnE3ZwKMSgU+"
Content-Disposition: inline
List-Id: <linux1394-devel.lists.sourceforge.net>
To: linux1394-devel@lists.sourceforge.net
Cc: zaitcev@redhat.com

--8t9RHnE3ZwKMSgU+
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline

Now with new incompatible ABI!

This is against HEAD.

This version uses a sync IOCTL to get rid of the IRM_RESPONSE event,
making it easier to use from userspace.

This version also has a consolidated irm_lock_worker function, which
allows for code-reuse and better optimization.  The generated code for
this patch is significantly smaller than v1.

Also, ALLOCATE_CHANNEL and FREE_CHANNEL have been replaced by
ALLOCATE_CHANNELS and FREE_CHANNELS which take bitmaps of channels to
allocate/free.  This version attempts to allocate all of the channels
whose bits are set.  A future version may allocate only one of them.

This version adds support for (if we are the IRM) allocating the
broadcast channel and manipulating the broadcast channel register on
all devices attached to the device bus to indicate that the broadcast
channel is avaliable.  Because Stefan Richter's "implement
broadcast_channel CSR for 1394a compliance" patch is not yet in HEAD,
this patch includes it.  The version that gets checked in won't, for
proper author attribution.

Oh, and the GET_BROADCAST_CHANNEL ioctl now reads our own broadcast
channel register.  And thanks to Stephan's patch, it works!

This version also implements a SEND_BROADCAST ioctl.  It allows
coriander to send broadcast requests to multiple cameras at the same
time.  We should discuss what security priveleges all of these
requests should require.

The GET_{FREE,ALLOCATED}_{CHANNELS,BANDWIDTH} requests are useful for
bus management apps (imagine a GUI that shows the state of your
Firewire bus) and automated testing.  Automated testing without them
is rather difficult, so we should keep them.

Again, this is not a final patch, so don't bother commenting on the
coding style violations.  First we need to agree on an ABI. . .

This patch worked with a modified libdc1394 and coriander, running two
cameras on the same bus (also on two different busses on the same
host).  When I get more cameras I'll be able to do a more exhaustive
test.

This patch applied to 2.6.26-0.54.rc4.git5.fc10.i686.  I have not yet
tested it on 64-bit on big-endian hardware.

Like the previous patch, this one creates a new spinlock: the
device->client_list_lock, which only protects the client_list in the
device.  This allows client_device_bus_reset() to not deadlock when it
calls fw_send_request(), which needs the card->lock.

The RESOURCE_REALLOCATED event is required because otherwise userspace
will not know how long to wait after a BUS_RESET event before assuming
it can continue using resources that were allocated with
REALLOCATE_AFTER_BUS_RESET.

Once again, if you're interested in my unit-test userspace tool, or my
patch for libdc1394 to use this functionality, let me know.

			-- JF

--8t9RHnE3ZwKMSgU+
Content-Type: text/plain; charset=us-ascii
Content-Disposition: attachment; filename="linux-2.6-firewire-resource.patch"

diff -pru linux-2.6.25.noarch/drivers/firewire/fw-card.c ../../../firewire/firewire-2008-06-04/fw-card.c
--- linux-2.6.25.noarch/drivers/firewire/fw-card.c	2008-06-03 16:18:29.000000000 -0400
+++ ../../../firewire/firewire-2008-06-04/fw-card.c	2008-06-04 16:25:51.000000000 -0400
@@ -403,6 +403,7 @@ fw_card_initialize(struct fw_card *card,
 	card->current_tlabel = 0;
 	card->tlabel_mask = 0;
 	card->color = 0;
+	card->broadcast_channel = BROADCAST_CHANNEL_INITIAL;
 
 	INIT_LIST_HEAD(&card->transaction_list);
 	spin_lock_init(&card->lock);
diff -pru linux-2.6.25.noarch/drivers/firewire/fw-cdev.c ../../../firewire/firewire-2008-06-04/fw-cdev.c
--- linux-2.6.25.noarch/drivers/firewire/fw-cdev.c	2008-06-03 16:50:45.000000000 -0400
+++ ../../../firewire/firewire-2008-06-04/fw-cdev.c	2008-06-04 16:26:59.000000000 -0400
@@ -38,6 +38,44 @@
 #include "fw-topology.h"
 #include "fw-device.h"
 
+/*
+   These must not overlap the FW_IRM_* macros
+   These are used for the do_what field in the irm_thingy struct.
+ */
+#define REALLOC_CHANS_HI	20
+#define REALLOC_CHANS_LO	21
+#define REALLOC_BANDWIDTH	22
+#define GET_CHANS_LO		23
+#define AUTO_FREE_CHANS_HI	24
+#define AUTO_FREE_CHANS_LO	25
+#define AUTO_FREE_BW		26
+#define ALLOC_CHANS_LO		27
+#define FREE_CHANS_LO		28
+#define BCAST_ALLOC_CHANNEL	29
+#define BCAST_LOOP_DEVICES	30
+#define BCAST_READ_BCAST	31
+#define BCAST_WRITE_BCAST	32
+
+/*
+   This must not overlap with a real rcode.  It is passed te irm_lock_worker
+   to say "Pretend a request just failed, and do a retry".
+ */
+#define RCODE_DUMMY		~0
+
+/* Maybe this should be in firewire-constants.h */
+
+#define MAXIMUM_BANDWIDTH               4915
+
+/* laziness macros */
+/*
+ * Because of the hoopyness of big-endian addressing, "high" channels are #0-31
+ * and "low" channels are 32-63.
+ */
+#define HIGH_CHANNELS	0xFFFFFFFF00000000ULL
+#define LOW_CHANNELS	0xFFFFFFFFULL
+#define U32_MAX		0xFFFFFFFFU
+
+
 struct client;
 struct client_resource {
 	struct list_head link;
@@ -73,6 +111,34 @@ struct iso_interrupt {
 	struct fw_cdev_event_iso_interrupt interrupt;
 };
 
+struct resource_status {
+	struct event event;
+	struct fw_cdev_event_resource_status status;
+};
+
+/*
+   Most of the elements of this structure aren't used most of the time.
+   This is a side-effect of using the same structure and callback for three
+   different purposes.  But it does make the code smaller, and somewhat easier
+   to read.  I think.
+ */
+struct irm_thingy {
+	/* must come first because queue_event frees the event */
+	struct event event;
+	struct fw_transaction transaction;
+	struct client *client;
+	u32 do_what;
+	u32 generation;
+	u32 lock_data[2];
+	struct client_resource resource;
+	u64 data;
+	u32 flags;
+	u32 got_data;
+	__be32 tmpval;
+	u32 retval;
+	struct completion done;
+};
+
 struct client {
 	u32 version;
 	struct fw_device *device;
@@ -89,6 +155,13 @@ struct client {
 	unsigned long vm_start;
 
 	struct list_head link;
+	/*
+	 * Resources allocated by this client on the IRM
+	 */
+	u32 foc_bandwidth;	/* free this bandwidth on close */
+	u32 rabr_bandwidth;	/* (attempt to) reallocate this bandwidth after a bus reset */
+	u64 foc_channels;	/* Free these channels on close */
+	u64 rabr_channels;	/* (attempt to) Reallocate these channels after a bus reset */
 };
 
 static inline void __user *
@@ -132,9 +205,9 @@ static int fw_device_op_open(struct inod
 
 	file->private_data = client;
 
-	spin_lock_irqsave(&device->card->lock, flags);
+	spin_lock_irqsave(&device->client_list_lock, flags);
 	list_add_tail(&client->link, &device->client_list);
-	spin_unlock_irqrestore(&device->card->lock, flags);
+	spin_unlock_irqrestore(&device->client_list_lock, flags);
 
 	return 0;
 }
@@ -226,38 +299,621 @@ static void
 for_each_client(struct fw_device *device,
 		void (*callback)(struct client *client))
 {
-	struct fw_card *card = device->card;
 	struct client *c;
 	unsigned long flags;
 
-	spin_lock_irqsave(&card->lock, flags);
+	spin_lock_irqsave(&device->client_list_lock, flags);
 
 	list_for_each_entry(c, &device->client_list, link)
 		callback(c);
 
-	spin_unlock_irqrestore(&card->lock, flags);
+	spin_unlock_irqrestore(&device->client_list_lock, flags);
+}
+
+static void
+send_resource_status ( struct client *client, __u32 type, __u32 bandwidth,
+		      __u64 channels )
+{
+	struct resource_status *r;
+
+	r = kzalloc ( sizeof(*r), GFP_ATOMIC );
+	if (r == NULL) {
+		fw_notify("Out of memory when allocating resource status event\n");
+		return;
+	}
+	r->status.closure = client->bus_reset_closure;
+	r->status.type = type;
+	r->status.bandwidth = bandwidth;
+	r->status.channels = channels;
+	queue_event(client, &r->event, &r->status, sizeof(r->status), NULL, 0);
 }
 
 static void
-queue_bus_reset_event(struct client *client)
+broadcast_worker(struct fw_card *card, int rcode, void *payload,
+		  size_t length, void *data)
+{
+	struct irm_thingy *a = data;
+	u32 lout;
+
+	switch ( a->do_what ) {
+
+	case BCAST_ALLOC_CHANNEL:
+		if ( rcode != RCODE_COMPLETE || length != 4 ) {
+			fw_error ( "IRM broadcast call failed (%d %x %x)\n",
+ a->do_what, rcode, length );
+			complete ( &a->done );
+			return;
+		}
+		memcpy(&lout, payload, 4 );
+		if ( lout == a->lock_data[0] || ( be32_to_cpu(lout) & 0x01 ) == 0 ) {
+			a->do_what = BCAST_LOOP_DEVICES;
+			complete(&a->done);
+			return;
+		}
+		a->lock_data[0] = lout;
+		a->lock_data[1] = cpu_to_be32( be32_to_cpu(lout) & ~1);
+		fw_send_request(card, &a->transaction, TCODE_LOCK_COMPARE_SWAP,
+ card->irm_node->node_id, a->generation, card->irm_node->max_speed,
+ CSR_REGISTER_BASE + CSR_CHANNELS_AVAILABLE_HI, &a->lock_data[0], 8,
+ broadcast_worker, a);
+		return;
+
+	case BCAST_READ_BCAST:
+		if ( rcode != RCODE_COMPLETE || length != 4 ) {
+			fw_error ( "IRM broadcast call failed (%d %x %x)\n",
+ a->do_what, rcode, length );
+			a->got_data = 0;
+			complete ( &a->done );
+			return;
+		}
+		memcpy(&lout, payload, 4 );
+		a->got_data = lout;
+		complete ( &a->done );
+		return;
+
+	case BCAST_WRITE_BCAST:
+		if ( rcode != RCODE_COMPLETE || length != 0 )
+			fw_error ( "IRM broadcast call failed (%d %x %x)\n",
+ a->do_what, rcode, length );
+		else
+			a->got_data = 0;
+		complete ( &a->done );
+		return;
+	}
+}
+
+static void
+irm_lock_worker(struct fw_card *card, int rcode, void *payload,
+		  size_t length, void *data)
+{
+	struct irm_thingy *a = data;
+	struct client *client = a->client;
+	u32 lout;
+	u32 lin;
+	u32 ld1;
+	u64 offset;
+	u64 chans;
+
+	if ( (rcode != RCODE_COMPLETE && rcode != RCODE_DUMMY) || length != 4) {
+		fw_error ( "IRM call failed (%d %x %x)\n", a->do_what,
+ rcode, length );
+		/* FIXME: retry on BUSY? */
+		switch ( a->do_what ) {
+
+		case REALLOC_CHANS_HI:
+			if ( rcode == RCODE_GENERATION ) {
+				/*
+				 * Bus reset storm.
+				 * Another attempt to reallocate has already
+				 * been spawned.
+				 */
+				goto unlock_free_and_ret;
+			}
+			lin = client->rabr_channels>>32;
+			client->rabr_channels &= ~HIGH_CHANNELS;
+			client->foc_channels &= ~HIGH_CHANNELS;
+			send_resource_status ( client,
+ FW_CDEV_EVENT_RESOURCE_LOST, 0U, (u64)lin<<32 );
+			goto free_and_ret;
+
+		case REALLOC_CHANS_LO:
+			if ( rcode == RCODE_GENERATION ) {
+				/*
+				 * Bus reset storm.
+				 * Another attempt to reallocate has already
+				 * been spawned.
+				 */
+				goto unlock_free_and_ret;
+			}
+			lin = client->rabr_channels&LOW_CHANNELS;
+			client->rabr_channels &= ~LOW_CHANNELS;
+			client->foc_channels &= ~LOW_CHANNELS;
+			send_resource_status ( client,
+ FW_CDEV_EVENT_RESOURCE_LOST, 0U, (u64)lin );
+			goto free_and_ret;
+
+		case REALLOC_BANDWIDTH:
+			if ( rcode == RCODE_GENERATION ) {
+				/*
+				 * Bus reset storm.
+				 * Another attempt to reallocate has already
+				 * been spawned.
+				 */
+				goto unlock_free_and_ret;
+			}
+			lin = client->rabr_bandwidth;
+			client->rabr_bandwidth = 0;
+			client->foc_bandwidth = 0;
+			send_resource_status ( client,
+ FW_CDEV_EVENT_RESOURCE_LOST, lin, 0ULL );
+			goto free_and_ret;
+
+		case FW_IRM_ALLOCATE_CHANNELS:
+		case FW_IRM_FREE_CHANNELS:
+		case FW_IRM_ALLOCATE_BANDWIDTH:
+		case FW_IRM_FREE_BANDWIDTH:
+		case ALLOC_CHANS_LO:
+		case FREE_CHANS_LO:
+			a->retval = -EIO;
+			a->flags = 0;
+			a->data = rcode;
+			goto complete_and_ret;
+
+		case AUTO_FREE_CHANS_HI:
+		case AUTO_FREE_CHANS_LO:
+		case AUTO_FREE_BW:
+			goto complete_and_ret;
+
+		default:
+			BUG();
+		}
+	}
+	memcpy(&lout, payload, 4 );
+	if ( rcode == RCODE_COMPLETE && lout == a->lock_data[0] ) {
+		switch ( a->do_what ) {
+
+		case REALLOC_CHANS_HI:
+			fw_notify ( "HI done: %x %x \n", a->lock_data[0], a->lock_data[1] );
+			send_resource_status ( client,
+ FW_CDEV_EVENT_RESOURCE_REALLOCATED, 0U,
+ client->rabr_channels&HIGH_CHANNELS );
+			goto free_and_ret;
+
+		case REALLOC_CHANS_LO:
+			fw_notify ( "LO done: %x %x \n", a->lock_data[0], a->lock_data[1] );
+			send_resource_status ( client,
+ FW_CDEV_EVENT_RESOURCE_REALLOCATED, 0U,
+ client->rabr_channels&LOW_CHANNELS );
+			goto free_and_ret;
+
+		case REALLOC_BANDWIDTH:
+			send_resource_status ( client,
+ FW_CDEV_EVENT_RESOURCE_REALLOCATED, client->rabr_bandwidth, 0ULL );
+			goto free_and_ret;
+
+		case FW_IRM_ALLOCATE_CHANNELS:
+			chans = a->data&HIGH_CHANNELS;
+			if ( a->flags & FW_IRM_REALLOC_AFTER_RESET )
+				client->rabr_channels |= chans;
+			if ( ( a->flags & FW_IRM_KEEP_ALLOCATED ) == 0 )
+				client->foc_channels |= chans;
+			if ( ( a->data&LOW_CHANNELS  ) == 0 ) {
+				a->retval = 0;
+				a->flags = 0;
+				goto complete_and_ret;
+			}
+			a->do_what = ALLOC_CHANS_LO;
+			a->tmpval = cpu_to_be32(U32_MAX);
+			rcode = RCODE_DUMMY;
+			break;
+
+		case FW_IRM_FREE_CHANNELS:
+			chans = a->data&HIGH_CHANNELS;
+			if ( a->flags & FW_IRM_REALLOC_AFTER_RESET )
+				client->rabr_channels &= ~chans;
+			if ( ( a->flags & FW_IRM_KEEP_ALLOCATED ) == 0 )
+				client->foc_channels &= ~chans;
+			if ( ( a->data&LOW_CHANNELS  ) == 0 ) {
+				a->retval = 0;
+				a->flags = 0;
+				goto complete_and_ret;
+			}
+			a->do_what = FREE_CHANS_LO;
+			a->tmpval = cpu_to_be32(0U);
+			rcode = RCODE_DUMMY;
+			break;
+
+		case ALLOC_CHANS_LO:
+			chans = a->data&LOW_CHANNELS;
+			if ( a->flags & FW_IRM_REALLOC_AFTER_RESET )
+				client->rabr_channels |= chans;
+			if ( ( a->flags & FW_IRM_KEEP_ALLOCATED ) == 0 )
+				client->foc_channels |= chans;
+			a->retval = 0;
+			a->flags = 0;
+			goto complete_and_ret;
+
+		case FREE_CHANS_LO:
+			chans = a->data&LOW_CHANNELS;
+			if ( a->flags & FW_IRM_REALLOC_AFTER_RESET )
+				client->rabr_channels &= ~chans;
+			if ( ( a->flags & FW_IRM_KEEP_ALLOCATED ) == 0 )
+				client->foc_channels &= ~chans;
+			a->retval = 0;
+			a->flags = 0;
+			goto complete_and_ret;
+
+		case FW_IRM_ALLOCATE_BANDWIDTH:
+			if ( a->flags & FW_IRM_REALLOC_AFTER_RESET )
+				client->rabr_bandwidth += a->data;
+			if ( ( a->flags & FW_IRM_KEEP_ALLOCATED ) == 0 )
+				client->foc_bandwidth += a->data;
+			a->retval = 0;
+			a->flags = 0;
+			goto complete_and_ret;
+
+		case FW_IRM_FREE_BANDWIDTH:
+			if ( a->flags & FW_IRM_REALLOC_AFTER_RESET )
+				client->rabr_bandwidth -= a->data;
+			if ( ( a->flags & FW_IRM_KEEP_ALLOCATED ) == 0 )
+				client->foc_bandwidth -= a->data;
+			a->retval = 0;
+			a->flags = 0;
+			goto complete_and_ret;
+
+		case AUTO_FREE_CHANS_HI:
+		case AUTO_FREE_CHANS_LO:
+		case AUTO_FREE_BW:
+			goto complete_and_ret;
+
+		default:
+			BUG();
+		}
+	}
+	lout = be32_to_cpu(lout);
+	switch ( a->do_what ) {
+
+	case REALLOC_CHANS_HI:
+		lin = client->rabr_channels>>32;
+		if ( (lin & lout) != lin ) {
+			u32 chan_lost;
+
+			chan_lost = lin & ~lout;
+			fw_error ( "irm_lock_worker high channels lost %x %x %x\n", lin, lout, chan_lost );
+			client->rabr_channels &= ~((u64)chan_lost<<32);
+			client->foc_channels &= ~((u64)chan_lost<<32);
+			send_resource_status ( client, FW_CDEV_EVENT_RESOURCE_LOST, 0,
+ (u64)(chan_lost)<<32 );
+			lin &= ~chan_lost;
+			if ( ! lin ) {
+				goto free_and_ret;
+			}
+		}
+		ld1 = lout&~lin;
+		offset = CSR_REGISTER_BASE + CSR_CHANNELS_AVAILABLE_HI;
+		break;
+
+	case REALLOC_CHANS_LO:
+		lin = client->rabr_channels & LOW_CHANNELS;
+		if ( (lin & lout) != lin ) {
+			u32 chan_lost;
+
+			chan_lost = lin & ~lout;
+			fw_error ( "irm_lock_worker: low channels lost %x %x %x\n", lin, lout, chan_lost );
+			client->rabr_channels &= ~(u64)chan_lost;
+			client->foc_channels &= ~(u64)chan_lost;
+			send_resource_status ( client, FW_CDEV_EVENT_RESOURCE_LOST, 0,
+ (u64)chan_lost );
+			lin &= ~chan_lost;
+			if ( ! lin ) {
+				goto free_and_ret;
+			}
+		}
+		ld1 = lout&~lin;
+		offset = CSR_REGISTER_BASE + CSR_CHANNELS_AVAILABLE_LO;
+		break;
+
+	case REALLOC_BANDWIDTH:
+		lin = client->rabr_bandwidth;
+		if ( lin > lout ) {
+			fw_error ( "irm_lock_worker: not enough bandwidth %x %x\n", lin, lout );
+			client->rabr_bandwidth = 0;
+			client->foc_bandwidth = 0;
+			send_resource_status ( client,
+ FW_CDEV_EVENT_RESOURCE_LOST, lin, 0ULL );
+			goto free_and_ret;
+		}
+		ld1 = lout - lin;
+		offset = CSR_REGISTER_BASE + CSR_BANDWIDTH_AVAILABLE;
+		break;
+
+	case FW_IRM_ALLOCATE_CHANNELS:
+		lin = a->data>>32;
+		offset = CSR_REGISTER_BASE + CSR_CHANNELS_AVAILABLE_HI;
+		if ( (lout & lin) == 0 ) {
+			/* No free channels to allocate */
+			if ( a->data & LOW_CHANNELS ) {
+				/* try to allocate the low channels */
+				a->do_what = ALLOC_CHANS_LO;
+				a->data &= LOW_CHANNELS;
+				lout = U32_MAX;
+				ld1 = ~a->data;
+				offset = CSR_REGISTER_BASE + CSR_CHANNELS_AVAILABLE_LO;
+			} else {
+				a->retval = 0; /* FIXME: or an error? */
+				a->flags = 0; /* FIXME: or an error? */
+				a->data = 0U;
+				goto complete_and_ret;
+			}
+		} else
+			ld1 = lout & ~lin;
+		if ( rcode != RCODE_DUMMY ) {
+			/* some channels in range can not be allocated */
+			a->data &= ((u64)lout<<32) | LOW_CHANNELS;
+		}
+		break;
+
+	case FW_IRM_FREE_CHANNELS:
+		lin = a->data>>32;
+		offset = CSR_REGISTER_BASE + CSR_CHANNELS_AVAILABLE_HI;
+		if ( ( lout & lin ) == lin ) {
+			/* no allocated channels to free */
+			if ( a->data&LOW_CHANNELS ) {
+				/* try to free the low channels */
+				a->do_what = FREE_CHANS_LO;
+				a->data &= LOW_CHANNELS;
+				lout = 0;
+				ld1 = a->data;
+				offset = CSR_REGISTER_BASE + CSR_CHANNELS_AVAILABLE_LO;
+			} else {
+				a->retval = 0; /* FIXME: or an error? */
+				a->flags = 0; /* FIXME: or an error? */
+				a->data = 0U;
+				goto complete_and_ret;
+			}
+		} else
+			ld1 = lout | lin;
+		if ( rcode != RCODE_DUMMY ) {
+			/* some channels in range are already free */
+			a->data &= (~(u64)lout<<32) | LOW_CHANNELS;
+		}
+		break;
+
+	case ALLOC_CHANS_LO:
+		lin = a->data&LOW_CHANNELS;
+		offset = CSR_REGISTER_BASE + CSR_CHANNELS_AVAILABLE_LO;
+		if ( (lout & lin) == 0 ) {
+			/* no channels to allocate succeeded */
+			a->retval = 0; /* FIXME: or an error? */
+			a->flags = 0; /* FIXME: or an error? */
+			a->data = 0U;
+			goto complete_and_ret;
+		}
+		if ( rcode != RCODE_DUMMY ) {
+			/* some channels in range were already allocated */
+			a->data &= HIGH_CHANNELS | lout;
+		}
+		ld1 = lout & ~lin;
+		break;
+
+	case FREE_CHANS_LO:
+		lin = a->data&LOW_CHANNELS;
+		offset = CSR_REGISTER_BASE + CSR_CHANNELS_AVAILABLE_LO;
+		if ( ( lout & lin ) == lin ) {
+			/* no channels to free succeded */
+			a->retval = 0; /* FIXME: or an error? */
+			a->flags = 0; /* FIXME: or an error? */
+			a->data = 0U;
+			goto complete_and_ret;
+		}
+		if ( rcode != RCODE_DUMMY ) {
+			/* some channels in range were already free */
+			a->data &= HIGH_CHANNELS | ~lout;
+		}
+		ld1 = lout | lin;
+		break;
+
+	case FW_IRM_ALLOCATE_BANDWIDTH:
+		lin = a->data;
+		if ( lin > lout ) {
+			a->retval = 0; /* FIXME: or an error? */
+			a->flags = 0; /* FIXME: or an error? */
+			a->data = 0U;
+			goto complete_and_ret;
+		}
+		ld1 = lout - a->data;
+		offset = CSR_REGISTER_BASE + CSR_BANDWIDTH_AVAILABLE;
+		break;
+
+	case FW_IRM_FREE_BANDWIDTH:
+		if ( lout + a->data > MAXIMUM_BANDWIDTH ) {
+			fw_notify ( "freeing more than max bandwidth\n" );
+			ld1 = MAXIMUM_BANDWIDTH;
+		} else
+			ld1 = lout + a->data;
+		offset = CSR_REGISTER_BASE + CSR_BANDWIDTH_AVAILABLE;
+		break;
+
+	case AUTO_FREE_CHANS_HI:
+		ld1 = lout | (client->foc_channels>>32);
+		offset = CSR_REGISTER_BASE + CSR_CHANNELS_AVAILABLE_HI;
+		break;
+
+	case AUTO_FREE_CHANS_LO:
+		ld1 = lout | (client->foc_channels&LOW_CHANNELS);
+		offset = CSR_REGISTER_BASE + CSR_CHANNELS_AVAILABLE_LO;
+		break;
+
+	case AUTO_FREE_BW:
+		ld1 = lout + client->foc_bandwidth;
+		if ( ld1 > MAXIMUM_BANDWIDTH )
+			ld1 = MAXIMUM_BANDWIDTH;
+		offset = CSR_REGISTER_BASE + CSR_BANDWIDTH_AVAILABLE;
+		break;
+
+	default:
+		BUG();
+	}
+	a->lock_data[0] = cpu_to_be32(lout);
+	a->lock_data[1] = cpu_to_be32(ld1);
+	fw_send_request(card, &a->transaction, TCODE_LOCK_COMPARE_SWAP,
+			card->irm_node->node_id, a->generation,
+			card->irm_node->max_speed, offset, &a->lock_data[0], 8,
+			irm_lock_worker, a);
+	return;
+
+ unlock_free_and_ret:
+ free_and_ret:
+	kfree(a);
+	return;
+
+ complete_and_ret:
+	complete ( &a->done );
+	return;
+}
+
+static void
+client_device_bus_reset(struct client *client)
 {
 	struct bus_reset *bus_reset;
+	__u32 tmp;
+	struct irm_thingy *a;
+	struct fw_card *card;
+	int generation;
 
 	bus_reset = kzalloc(sizeof(*bus_reset), GFP_ATOMIC);
 	if (bus_reset == NULL) {
 		fw_notify("Out of memory when allocating bus reset event\n");
 		return;
 	}
-
+	generation = client->device->generation;
+	card = client->device->card;
 	fill_bus_reset_event(&bus_reset->reset, client);
 
 	queue_event(client, &bus_reset->event,
 		    &bus_reset->reset, sizeof(bus_reset->reset), NULL, 0);
+	if ( client->foc_bandwidth > client->rabr_bandwidth  )
+		tmp = client->foc_bandwidth - client->rabr_bandwidth;
+	else
+		tmp = 0;
+	if (   ( client->foc_channels & ~client->rabr_channels )
+	    || tmp ) {
+		/*
+		 * free-on-close channels and bandwidth that aren't reallocated
+		 * on bus reset were freed by the bus reset.
+		 */
+		send_resource_status ( client, FW_CDEV_EVENT_RESOURCE_LOST,
+ tmp, client->foc_channels & ~client->rabr_channels );
+		client->foc_channels &= client->rabr_channels;
+		client->foc_bandwidth -= tmp;
+	}
+	if ( client->rabr_channels & HIGH_CHANNELS ) {
+		a = kzalloc ( sizeof(*a), GFP_ATOMIC );
+		if (a == NULL) {
+			fw_notify("Out of memory reallocing high channels\n");
+			send_resource_status ( client,
+ FW_CDEV_EVENT_RESOURCE_LOST, client->rabr_bandwidth, client->rabr_channels );
+			client->foc_channels = 0ULL;
+			client->rabr_channels = 0ULL;
+			client->foc_bandwidth = 0U;
+			client->rabr_bandwidth = 0U;
+			return;
+		}
+		a->client = client;
+		a->generation = generation;
+		a->do_what = REALLOC_CHANS_HI;
+		a->tmpval = cpu_to_be32(U32_MAX);
+		irm_lock_worker ( card, RCODE_DUMMY, &a->tmpval, 4, a );
+	}
+	if ( client->rabr_channels & LOW_CHANNELS ) {
+		a = kzalloc ( sizeof(*a), GFP_ATOMIC );
+		if (a == NULL) {
+			fw_notify("Out of memory reallocing low channels\n");
+			send_resource_status ( client,
+ FW_CDEV_EVENT_RESOURCE_LOST, client->rabr_bandwidth,
+ client->rabr_channels&LOW_CHANNELS );
+			client->foc_channels &= ~LOW_CHANNELS;
+			client->rabr_channels &= ~LOW_CHANNELS;
+			client->foc_bandwidth = 0U;
+			client->rabr_bandwidth = 0U;
+			return;
+		}
+		a->client = client;
+		a->generation = generation;
+		a->do_what = REALLOC_CHANS_LO;
+		a->tmpval = cpu_to_be32(U32_MAX);
+		irm_lock_worker ( card, RCODE_DUMMY, &a->tmpval, 4, a );
+	}
+	if ( client->rabr_bandwidth ) {
+		a = kzalloc ( sizeof(*a), GFP_ATOMIC );
+		if (a == NULL) {
+			fw_notify("Out of memory reallocing bandwidth\n");
+			send_resource_status ( client,
+ FW_CDEV_EVENT_RESOURCE_LOST, client->rabr_bandwidth, 0ULL );
+			client->rabr_channels = 0U;
+			client->rabr_bandwidth = 0U;
+			return;
+		}
+		a->client = client;
+		a->generation = generation;
+		a->do_what = REALLOC_BANDWIDTH;
+		a->tmpval = cpu_to_be32(MAXIMUM_BANDWIDTH);
+		irm_lock_worker ( card, RCODE_DUMMY, &a->tmpval, 4, a );
+	}
+}
+
+static int device_set_broadcast(struct device *dev, void *data)
+{
+	struct fw_device *d = fw_device(dev);
+	struct irm_thingy *a = data;
+
+	a->do_what = BCAST_READ_BCAST;
+	fw_send_request ( d->card, &a->transaction,
+ TCODE_READ_QUADLET_REQUEST, d->node_id, a->generation, d->max_speed,
+ CSR_REGISTER_BASE + CSR_BROADCAST_CHANNEL, &a->lock_data[0], 4,
+ broadcast_worker, a );
+	wait_for_completion ( &a->done );
+	if ( a->got_data == be32_to_cpu(BROADCAST_CHANNEL_INITIAL) ) {
+		a->do_what = BCAST_WRITE_BCAST;
+		a->lock_data[0] = cpu_to_be32(BROADCAST_CHANNEL_INITIAL|BROADCAST_CHANNEL_VALID);
+		fw_send_request ( d->card, &a->transaction,
+ TCODE_WRITE_QUADLET_REQUEST, d->node_id, a->generation, d->max_speed,
+ CSR_REGISTER_BASE + CSR_BROADCAST_CHANNEL, &a->lock_data[0], 4,
+ broadcast_worker, a );
+		wait_for_completion ( &a->done );
+		if ( a->got_data == 0 )
+			fw_notify ( "Device %x broadcast channel updated\n", d->node_id );
+	}
+
+	return 0;
 }
 
 void fw_device_cdev_update(struct fw_device *device)
 {
-	for_each_client(device, queue_bus_reset_event);
+ 	if ( device->card->irm_node->node_id == device->node_id ) {
+		struct irm_thingy *a;
+
+		/* We are IRM, and must do some extra work */
+		a = kzalloc ( sizeof(*a), GFP_ATOMIC );
+		if (a != NULL) {
+			a->client = NULL;
+			a->generation = device->generation;
+			a->do_what = BCAST_ALLOC_CHANNEL;
+			a->lock_data[0] = cpu_to_be32(U32_MAX);
+			a->lock_data[1] = cpu_to_be32(U32_MAX&~1);
+			init_completion(&a->done);
+			fw_send_request(device->card, &a->transaction,
+ TCODE_LOCK_COMPARE_SWAP, device->node_id, a->generation,
+ device->max_speed, CSR_REGISTER_BASE + CSR_CHANNELS_AVAILABLE_HI,
+ &a->lock_data[0], 8, broadcast_worker, a);
+			wait_for_completion ( &a->done );
+			if ( a->do_what == BCAST_LOOP_DEVICES ) {
+				device_for_each_child(device->card->device, a, device_set_broadcast);
+			}
+		} else
+			fw_notify("Out of memory updating IRM\n");
+	}
+	for_each_client(device, client_device_bus_reset);
 }
 
 static void wake_up_client(struct client *client)
@@ -855,6 +1511,228 @@ static int ioctl_get_cycle_timer(struct 
 	return 0;
 }
 
+static void
+release_irm_transaction(struct client *client, struct client_resource *resource)
+{
+	struct response *response =
+		container_of(resource, struct response, resource);
+
+	fw_cancel_transaction(client->device->card, &response->transaction);
+}
+
+static void
+irm_read_callback(struct fw_card *card, int rcode,
+		  void *payload, size_t length, void *data)
+{
+	struct irm_thingy *a = data;
+	u32 lout;
+
+	if (rcode != RCODE_COMPLETE || length != 4) {
+		a->retval = -EIO; /* FIXME: or a different error? */
+		a->flags = 0; /* FIXME: or an error? */
+		a->data = rcode;
+		complete ( &a->done );
+		return;
+	}
+
+	memcpy(&lout, payload, 4 );
+	switch ( a->do_what ) {
+
+	case FW_IRM_GET_FREE_CHANNELS:
+		a->got_data = lout;
+		a->do_what = GET_CHANS_LO;
+		fw_send_request(card, &a->transaction,
+ TCODE_READ_QUADLET_REQUEST, card->irm_node->node_id, a->generation,
+ card->irm_node->max_speed, CSR_REGISTER_BASE + CSR_CHANNELS_AVAILABLE_LO,
+ &a->got_data, 4, irm_read_callback, a);
+		return;
+
+	case GET_CHANS_LO:
+		a->retval = 0;
+		a->flags = 0;
+		a->data = (u64)be32_to_cpu(a->got_data)<<32 | be32_to_cpu(lout);
+		complete(&a->done );
+		return;
+
+	case FW_IRM_GET_BROADCAST_CHANNEL:
+	case FW_IRM_GET_FREE_BANDWIDTH:
+		a->retval = 0;
+		a->flags = 0;
+		a->data = be32_to_cpu(lout);
+		complete ( &a->done );
+		return;
+
+	default:
+		BUG();
+	}
+}
+
+
+static int ioctl_irm_call(struct client *client, void *buffer)
+{
+	struct fw_device *device = client->device;
+	struct fw_card *card = device->card;
+	struct fw_cdev_irm_request *i_request = buffer;
+	struct irm_thingy *a;
+	unsigned long flags;
+	u64 offset = 0;
+	int retval;
+
+	if (  i_request->flags & ~(FW_IRM_REALLOC_AFTER_RESET|FW_IRM_KEEP_ALLOCATED) )
+		return -EINVAL;
+	a = kmalloc(sizeof(*a), GFP_KERNEL);
+	if (a == NULL)
+		return -ENOMEM;
+
+	init_completion ( &a->done );
+	a->do_what = i_request->request;
+	a->flags = i_request->flags;
+	a->data = i_request->data;
+	a->generation = device->generation;
+	a->client = client;
+	a->got_data = 0;
+	a->resource.release = release_irm_transaction;
+	add_client_resource(client, &a->resource);
+
+	switch (i_request->request) {
+
+	case FW_IRM_GET_FREE_CHANNELS:
+		offset = CSR_REGISTER_BASE + CSR_CHANNELS_AVAILABLE_HI;
+		break;
+
+	case FW_IRM_GET_FREE_BANDWIDTH:
+		offset = CSR_REGISTER_BASE + CSR_BANDWIDTH_AVAILABLE;
+		break;
+
+	case FW_IRM_GET_BROADCAST_CHANNEL:
+		fw_send_request(device->card, &a->transaction,
+ TCODE_READ_QUADLET_REQUEST, device->card->local_node->node_id, a->generation,
+ device->card->local_node->max_speed, CSR_REGISTER_BASE + CSR_BROADCAST_CHANNEL, &a->got_data, 4,
+ irm_read_callback, a);
+		goto wait_now;
+
+	case FW_IRM_ALLOCATE_CHANNELS:
+		if ( a->data == 0 )
+			goto invalid;
+		a->tmpval = cpu_to_be32(U32_MAX);
+		irm_lock_worker ( card, RCODE_DUMMY, &a->tmpval, 4, a );
+		goto wait_now;
+
+	case FW_IRM_FREE_CHANNELS:
+		if ( a->data == 0 )
+			goto invalid;
+		a->tmpval = cpu_to_be32(0U);
+		irm_lock_worker ( card, RCODE_DUMMY, &a->tmpval, 4, a );
+		goto wait_now;
+
+	case FW_IRM_ALLOCATE_BANDWIDTH:
+		if ( a->data == 0 )
+			goto invalid;
+		a->tmpval = cpu_to_be32(MAXIMUM_BANDWIDTH);
+		irm_lock_worker ( card, RCODE_DUMMY, &a->tmpval, 4, a );
+		goto wait_now;
+
+	case FW_IRM_FREE_BANDWIDTH:
+		if ( a->data == 0 )
+			goto invalid;
+		a->tmpval = cpu_to_be32(0U);
+		irm_lock_worker ( card, RCODE_DUMMY, &a->tmpval, 4, a );
+		goto wait_now;
+
+	case FW_IRM_GET_ALLOCATED_CHANNELS:
+		if (  i_request->flags & (~FW_IRM_REALLOC_AFTER_RESET) )
+			goto invalid;
+
+		i_request->data = (i_request->flags & FW_IRM_REALLOC_AFTER_RESET) ? client->rabr_channels : client->foc_channels;
+		i_request->flags = 0;
+		retval = 0;
+		goto done;
+
+	case FW_IRM_GET_ALLOCATED_BANDWIDTH:
+		if (  i_request->flags & (~FW_IRM_REALLOC_AFTER_RESET) )
+			goto invalid;
+
+		i_request->data = (i_request->flags & FW_IRM_REALLOC_AFTER_RESET) ? client->rabr_bandwidth : client->foc_bandwidth;
+		i_request->flags = 0;
+		retval = 0;
+		goto done;
+
+	case FW_IRM_CHANGE_CHANNEL_STATE:
+		goto invalid;
+
+	case FW_IRM_CHANGE_BANDWIDTH_STATE:
+		goto invalid;
+
+	default:
+		goto invalid;
+
+	}
+	fw_send_request(device->card, &a->transaction,
+ TCODE_READ_QUADLET_REQUEST, device->card->irm_node->node_id, a->generation,
+ device->card->irm_node->max_speed, offset, &a->got_data, 4, irm_read_callback,
+ a);
+
+ wait_now:
+	wait_for_completion ( &a->done );
+	retval = a->retval;
+	i_request->data = a->data;
+	i_request->flags = a->flags;
+	goto done;
+
+ invalid:
+	retval = -EINVAL;
+
+ done:
+	spin_lock_irqsave(&client->lock, flags);
+	list_del(&a->resource.link);
+	spin_unlock_irqrestore(&client->lock, flags);
+	kfree(a);
+	return retval;
+}
+
+static int ioctl_send_broadcast(struct client *client, void *buffer)
+{
+	struct fw_device *device = client->device;
+	struct fw_cdev_send_request *request = buffer;
+	struct response *response;
+
+	/* What is the biggest size we'll accept, really? */
+	if (request->length > 4096)
+		return -EINVAL;
+
+	response = kmalloc(sizeof(*response) + request->length, GFP_KERNEL);
+	if (response == NULL)
+		return -ENOMEM;
+
+	response->client = client;
+	response->response.length = request->length;
+	response->response.closure = request->closure;
+
+	if (request->data &&
+	    copy_from_user(response->response.data,
+			   u64_to_uptr(request->data), request->length)) {
+		kfree(response);
+		return -EFAULT;
+	}
+
+	response->resource.release = release_transaction;
+	add_client_resource(client, &response->resource);
+
+	fw_send_request(device->card, &response->transaction,
+			request->tcode & 0x1f,
+			device->node->node_id|0x3F,
+			request->generation,
+			device->max_speed,
+			request->offset,
+			response->response.data, request->length,
+			complete_transaction, response);
+
+	if (request->data)
+		return sizeof(request) + request->length;
+	else
+		return sizeof(request);
+}
+
 static int (* const ioctl_handlers[])(struct client *client, void *buffer) = {
 	ioctl_get_info,
 	ioctl_send_request,
@@ -869,6 +1747,8 @@ static int (* const ioctl_handlers[])(st
 	ioctl_start_iso,
 	ioctl_stop_iso,
 	ioctl_get_cycle_timer,
+	ioctl_irm_call,
+	ioctl_send_broadcast,
 };
 
 static int
@@ -971,13 +1851,42 @@ static int fw_device_op_mmap(struct file
 
 static int fw_device_op_release(struct inode *inode, struct file *file)
 {
+	struct irm_thingy f;
 	struct client *client = file->private_data;
 	struct event *e, *next_e;
 	struct client_resource *r, *next_r;
 	unsigned long flags;
+	struct fw_device *device = client->device;
+
+	init_completion ( &f.done );
+	f.client = client;
+	f.generation = device->generation;
+	/*
+	 * it would be an optimization to fire off the channel and bandwidth free
+	 * requests in parallel, but I don't think it would actually gain us much,
+	 * because they're all going to the same IRM.
+	 */
+	if ( client->foc_channels&HIGH_CHANNELS ) {
+		f.tmpval = cpu_to_be32(0U);
+		f.do_what = AUTO_FREE_CHANS_HI;
+		irm_lock_worker ( device->card, RCODE_DUMMY, &f.tmpval, 4, &f );
+		wait_for_completion(&f.done);
+	}
+	if ( client->foc_channels&LOW_CHANNELS ) {
+		f.tmpval = cpu_to_be32(0U);
+		f.do_what = AUTO_FREE_CHANS_LO;
+		irm_lock_worker ( device->card, RCODE_DUMMY, &f.tmpval, 4, &f );
+		wait_for_completion(&f.done);
+	}
+	if ( client->foc_bandwidth ) {
+		f.tmpval = cpu_to_be32(0U);
+		f.do_what = AUTO_FREE_BW;
+		irm_lock_worker ( device->card, RCODE_DUMMY, &f.tmpval, 4, &f );
+		wait_for_completion(&f.done);
+	}
 
 	if (client->buffer.pages)
-		fw_iso_buffer_destroy(&client->buffer, client->device->card);
+		fw_iso_buffer_destroy(&client->buffer, device->card);
 
 	if (client->iso_context)
 		fw_iso_context_destroy(client->iso_context);
@@ -993,11 +1902,11 @@ static int fw_device_op_release(struct i
 	list_for_each_entry_safe(e, next_e, &client->event_list, link)
 		kfree(e);
 
-	spin_lock_irqsave(&client->device->card->lock, flags);
+	spin_lock_irqsave(&device->client_list_lock, flags);
 	list_del(&client->link);
-	spin_unlock_irqrestore(&client->device->card->lock, flags);
+	spin_unlock_irqrestore(&device->client_list_lock, flags);
 
-	fw_device_put(client->device);
+	fw_device_put(device);
 	kfree(client);
 
 	return 0;
diff -pru linux-2.6.25.noarch/drivers/firewire/fw-device.c ../../../firewire/firewire-2008-06-04/fw-device.c
--- linux-2.6.25.noarch/drivers/firewire/fw-device.c	2008-06-03 16:50:45.000000000 -0400
+++ ../../../firewire/firewire-2008-06-04/fw-device.c	2008-06-04 16:27:56.000000000 -0400
@@ -951,6 +951,7 @@ void fw_node_event(struct fw_card *card,
 		device->node = fw_node_get(node);
 		device->node_id = node->node_id;
 		device->generation = card->generation;
+		spin_lock_init(&device->client_list_lock);
 		INIT_LIST_HEAD(&device->client_list);
 
 		/*
Only in ../../../firewire/firewire-2008-06-04/: fw-device.c.sav
diff -pru linux-2.6.25.noarch/drivers/firewire/fw-device.h ../../../firewire/firewire-2008-06-04/fw-device.h
--- linux-2.6.25.noarch/drivers/firewire/fw-device.h	2008-06-03 16:50:45.000000000 -0400
+++ ../../../firewire/firewire-2008-06-04/fw-device.h	2008-06-04 15:14:59.000000000 -0400
@@ -62,7 +62,8 @@ struct fw_device {
 	bool cmc;
 	struct fw_card *card;
 	struct device device;
-	struct list_head link;
+	/* take this lock while manipulating the client_list */
+	spinlock_t client_list_lock;
 	struct list_head client_list;
 	u32 *config_rom;
 	size_t config_rom_length;
diff -pru linux-2.6.25.noarch/drivers/firewire/fw-transaction.c ../../../firewire/firewire-2008-06-04/fw-transaction.c
--- linux-2.6.25.noarch/drivers/firewire/fw-transaction.c	2008-06-03 16:18:29.000000000 -0400
+++ ../../../firewire/firewire-2008-06-04/fw-transaction.c	2008-06-04 16:28:40.000000000 -0400
@@ -797,12 +797,13 @@ handle_registers(struct fw_card *card, s
 	int reg = offset & ~CSR_REGISTER_BASE;
 	unsigned long long bus_time;
 	__be32 *data = payload;
+	int rcode = RCODE_COMPLETE;
 
 	switch (reg) {
 	case CSR_CYCLE_TIME:
 	case CSR_BUS_TIME:
 		if (!TCODE_IS_READ_REQUEST(tcode) || length != 4) {
-			fw_send_response(card, request, RCODE_TYPE_ERROR);
+			rcode = RCODE_TYPE_ERROR;
 			break;
 		}
 
@@ -811,9 +812,19 @@ handle_registers(struct fw_card *card, s
 			*data = cpu_to_be32(bus_time);
 		else
 			*data = cpu_to_be32(bus_time >> 25);
-		fw_send_response(card, request, RCODE_COMPLETE);
 		break;
 
+	case CSR_BROADCAST_CHANNEL:
+		if (tcode == TCODE_READ_QUADLET_REQUEST)
+			*data = cpu_to_be32(card->broadcast_channel);
+		else if (tcode == TCODE_WRITE_QUADLET_REQUEST)
+			card->broadcast_channel =
+			    (be32_to_cpu(*data) & BROADCAST_CHANNEL_VALID) |
+			    BROADCAST_CHANNEL_INITIAL;
+		else
+			rcode = RCODE_TYPE_ERROR;
+ 		break;
+ 
 	case CSR_BUS_MANAGER_ID:
 	case CSR_BANDWIDTH_AVAILABLE:
 	case CSR_CHANNELS_AVAILABLE_HI:
@@ -830,10 +841,12 @@ handle_registers(struct fw_card *card, s
 
 	case CSR_BUSY_TIMEOUT:
 		/* FIXME: Implement this. */
+
 	default:
-		fw_send_response(card, request, RCODE_ADDRESS_ERROR);
+		rcode = RCODE_ADDRESS_ERROR;
 		break;
 	}
+	fw_send_response(card, request, rcode);
 }
 
 static struct fw_address_handler registers = {
diff -pru linux-2.6.25.noarch/drivers/firewire/fw-transaction.h ../../../firewire/firewire-2008-06-04/fw-transaction.h
--- linux-2.6.25.noarch/drivers/firewire/fw-transaction.h	2008-06-03 16:18:29.000000000 -0400
+++ ../../../firewire/firewire-2008-06-04/fw-transaction.h	2008-06-04 16:29:12.000000000 -0400
@@ -80,6 +80,9 @@
 #define CSR_SPEED_MAP			0x2000
 #define CSR_SPEED_MAP_END		0x3000
 
+#define BROADCAST_CHANNEL_INITIAL	(1 << 31 | 31)
+#define BROADCAST_CHANNEL_VALID		(1 << 30)
+
 #define fw_notify(s, args...) printk(KERN_NOTICE KBUILD_MODNAME ": " s, ## args)
 #define fw_error(s, args...) printk(KERN_ERR KBUILD_MODNAME ": " s, ## args)
 
@@ -236,6 +239,7 @@ struct fw_card {
 	 */
 	int self_id_count;
 	u32 topology_map[252 + 3];
+	u32 broadcast_channel;
 
 	spinlock_t lock; /* Take this lock when handling the lists in
 			  * this struct. */
--- linux-2.6.25.noarch/include/linux/firewire-cdev.h	2008-06-03 16:51:38.000000000 -0400
+++ ../../../firewire/firewire-2008-06-04/firewire-cdev.h	2008-06-04 15:14:58.000000000 -0400
@@ -29,6 +29,8 @@
 #define FW_CDEV_EVENT_RESPONSE		0x01
 #define FW_CDEV_EVENT_REQUEST		0x02
 #define FW_CDEV_EVENT_ISO_INTERRUPT	0x03
+#define FW_CDEV_EVENT_RESOURCE_LOST	0x04
+#define FW_CDEV_EVENT_RESOURCE_REALLOCATED	0x05
 
 /**
  * struct fw_cdev_event_common - Common part of all fw_cdev_event_ types
@@ -147,15 +149,43 @@ struct fw_cdev_event_iso_interrupt {
 };
 
 /**
+ * struct fw_cdev_event_resource status - Sent when resources have attempted
+ * to be reallocated after a bus reset event.
+ * @closure:	See &fw_cdev_event_common;
+ *		the same as the bus reset closure set by a previous
+ *		%FW_CDEV_GET_INFO ioctl
+ * @type:	See &fw_cdev_event_common; either %FW_CDEV_EVENT_RESOURCE_LOST
+ *		or FW_CDEV_EVENT_RESOURCE_REALLOCATED
+ * @bandwidth:	If nonzero, the amount of bandwidth either reallocated or lost
+ * @channels:	If nonzero, a bitmask of the channels that were either
+ *		reallocated or lost
+ *
+ * This event is sent when the device has either successfully reallocated
+ * resources after a bus reset event, or when the device has stopped trying
+ * to reallocate them.
+ */
+struct fw_cdev_event_resource_status {
+	__u64 closure;
+	__u32 type;
+	__u32 bandwidth;
+	__u64 channels;
+};
+
+
+/**
  * union fw_cdev_event - Convenience union of fw_cdev_event_ types
  * @common:        Valid for all types
  * @bus_reset:     Valid if @common.type == %FW_CDEV_EVENT_BUS_RESET
  * @response:      Valid if @common.type == %FW_CDEV_EVENT_RESPONSE
  * @request:       Valid if @common.type == %FW_CDEV_EVENT_REQUEST
  * @iso_interrupt: Valid if @common.type == %FW_CDEV_EVENT_ISO_INTERRUPT
+ * @resource_status Valid if @common.type == %FW_CDEV_EVENT_RESOURCE_LOST
+ *		   or FW_CDEV_EVENT_RESOURCE_REALLOCATED
  *
- * Convenience union for userspace use.  Events could be read(2) into a char
- * buffer and then cast to this union for further processing.
+ * Convenience union for userspace use.  Events could be read(2) into an
+ * appropriately aligned char buffer and then cast to this union for further
+ * processing.  Note that for a request or response event, the data[] may make
+ * the size of the full event larger than sizeof(union fw_cdev_event).
  */
 union fw_cdev_event {
 	struct fw_cdev_event_common common;
@@ -163,6 +193,7 @@ union fw_cdev_event {
 	struct fw_cdev_event_response response;
 	struct fw_cdev_event_request request;
 	struct fw_cdev_event_iso_interrupt iso_interrupt;
+	struct fw_cdev_event_resource_status resource_status;
 };
 
 #define FW_CDEV_IOC_GET_INFO		_IOWR('#', 0x00, struct fw_cdev_get_info)
@@ -179,12 +210,15 @@ union fw_cdev_event {
 #define FW_CDEV_IOC_START_ISO		_IOW('#', 0x0a, struct fw_cdev_start_iso)
 #define FW_CDEV_IOC_STOP_ISO		_IOW('#', 0x0b, struct fw_cdev_stop_iso)
 #define FW_CDEV_IOC_GET_CYCLE_TIMER	_IOR('#', 0x0c, struct fw_cdev_get_cycle_timer)
+#define FW_CDEV_IOC_IRM_CALL		_IOWR('#', 0x0d, struct fw_cdev_irm_request)
+#define FW_CDEV_IOC_SEND_BROADCAST	_IOW('#', 0x0e, struct fw_cdev_send_request)
 
 /* FW_CDEV_VERSION History
  *
  * 1	Feb 18, 2007:  Initial version.
+ * 2	Apr 22, 2008:  IRM_CALL and SEND_BROADCAST added
  */
-#define FW_CDEV_VERSION		1
+#define FW_CDEV_VERSION		2
 
 /**
  * struct fw_cdev_get_info - General purpose information ioctl
@@ -474,4 +508,132 @@ struct fw_cdev_get_cycle_timer {
 	__u32 cycle_timer;
 };
 
+/*
+ * The following bits may be set on the flags variable of channel and bandwidth
+ * allocation requests.
+ *
+ * If FW_IRM_REALLOC_AFTER_RESET is set, the kernel
+ * will attempt to automatically reallocate the resource after a bus reset,
+ * and will send FW_CDEV_EVENT_RESOURCE_{LOST,REALLOCATED} events to show
+ * whether it succeeded or failed.
+ * if FW_IRM_KEEP_ALLOCATED is set, the kernel will not attempt to
+ * automatically free the resource when the device node is closed.  You
+ * should set this flag if the resource is going to be used by an external
+ * device (like a camera) that will continue to use the resource even if the
+ * application or host computer crashes.
+ */
+#define FW_IRM_REALLOC_AFTER_RESET	0x01
+#define FW_IRM_KEEP_ALLOCATED		0x02
+
+/*
+ * This bit must not be set on input, and will be set on output if the request
+ * failed.
+ */
+/* FIXME: not used yet */
+#define FW_IRM_REQUEST_FAILED		0x04
+
+
+/* These are the requests you can make with an FW_CDEV_IOC_IRM_CALL ioctl */
+/*
+ * The data and flags fields are ignored on input.
+ * On output, flags will be cleared, and data will contain a bitmask
+ * of the channels that the IRM lists as free.
+ * or FW_IRM_REQUEST_FAILED will be set in flags, and data will contain a
+ * reason why the request failed. FIXME: not yet implemented
+ */
+#define FW_IRM_GET_FREE_CHANNELS	0x00
+
+/*
+ * On input the data field of the request contains a bitmaks of the channels to
+ * allocate, and flags describes whether the channels should be freed on device
+ * close and/or reallocated after a bus reset.
+ * On success the flags field will be cleared, and data will contain a bitmask
+ * of the channels that were allocated.
+ * On failure, flags will have FW_IRM_REQUEST_FAILED set, and data will be
+ * undefined.
+ */
+#define FW_IRM_ALLOCATE_CHANNELS	0x01
+
+/*
+ * The data field of the request contains a bitmask of the channels to
+ * free.  The flags field should match the values that were used when the
+ * channels were allocated.
+ * On output the flags field will be cleared, and data will contain a bitmask
+ * of the channels that were successfully freed.
+ */
+#define FW_IRM_FREE_CHANNELS		0x02
+
+/*
+ * The data field of the request is ignored on input.
+ * If the flags field of the request has FW_IRM_REALLOC_AFTER_RESET bit set
+ * the data field will contain
+ * a bitmask of the channels that the kernel will attempt to reallocate
+ * after a bus reset event.  Otherwise it will contain a bitmask of the
+ * channels that the kernel will attempt to free when the device is closed.
+ */
+#define FW_IRM_GET_ALLOCATED_CHANNELS	0x03
+
+/*
+ * Not yet implemented.  When it is, it will allow you to change whether a
+ * particular channels will be automatically reallocated after a bus reset,
+ * and/or freed when the device is closed.
+ * The data field of the request will contain the channel to twiddle.
+ */
+#define FW_IRM_CHANGE_CHANNEL_STATE	0x04
+
+/*
+ * The data and flags fields are ignored on input.
+ * On output, data will
+ * contain the amount of bandwidth that the IRM lists as free.
+ */
+#define FW_IRM_GET_FREE_BANDWIDTH	0x05
+
+/*
+ * On input, data will contain the amount of bandwidth to allocate, and
+ * flags will describe whether the bandwidth should be freed on device close,
+ * and/or reallocated after a bus reset.
+ * On output, data will contain the amount of bandwidth allocated.
+ */
+#define FW_IRM_ALLOCATE_BANDWIDTH	0x06
+
+/*
+ * On input, data will contain the amount of bandwidth to free, and flags
+ * will indicate whether that amount of bandwidth should no longer be freed
+ * on device close or reallocated after a bus reset.
+ */
+#define FW_IRM_FREE_BANDWIDTH		0x07
+
+/*
+ * The data field is ignored on input.
+ * If the flags field of the request has FW_IRM_REALLOC_AFTER_RESET bit set
+ * on output the data field will contain
+ * the amount of bandwidth that the kernel will attempt to reallocate
+ * after a bus reset event.  Otherwise it will contain the amount of bandwidth
+ * that the kernel will attempt to free when the device is closed.
+ */
+#define FW_IRM_GET_ALLOCATED_BANDWIDTH	0x08
+
+/*
+ * Not yet implemented.  When it is, it will allow you to change whether
+ * bandwidth will be automatically reallocated after a bus reset,
+ * and/or freed when the device is closed.
+ * The data field of the request will contain the bandwidth to twiddle.
+ */
+#define FW_IRM_CHANGE_BANDWIDTH_STATE	0x09
+
+/*
+ * Both data and flags are ignored on input.
+ * Read the BROADCAST_CHANNEL register on the local node.  If the result is
+ * 0xC000001F, ISO channel 31 may be used for broadcast messages.
+ * If the result is 0x8000001F or anything else, the broadcast channel has
+ * not been configured on the firewire bus.
+ */
+#define FW_IRM_GET_BROADCAST_CHANNEL	0x0a
+
+struct fw_cdev_irm_request {
+	__u32 request;
+	__u32 flags;
+	__u64 data;
+};
+
 #endif /* _LINUX_FIREWIRE_CDEV_H */

--8t9RHnE3ZwKMSgU+--



