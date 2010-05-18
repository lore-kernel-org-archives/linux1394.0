Date: Tue, 18 May 2010 10:57:33 -0400
From: Jay Fenlason <fenlason@redhat.com>
Subject: [PATCH] two bugs, one patch
Message-ID: <20100518145732.GA18788@redhat.com>
Mime-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Transfer-Encoding: 8bit
Content-Disposition: inline
List-Id: <linux1394-devel.lists.sourceforge.net>
To: linux1394-devel@lists.sourceforge.net

Now that I'm writing an application that allocates address ranges for
other devices to access, I'm finding bugs in that area.  Last night's
bugs:

1: When a remote device does a LOCK_REQUEST, the core does not pass
the extended tcode to userspace.  This patch makes it use the
juju-specific tcodes listed in firewire-constants.h for incoming as
well as outgoing requests.

2: The incoming size of a LOCK_COMPARE_SWAP is 8 bytes, but the reply
length is four bytes.  There was no way for -cdev to tell -transaction
that the length on reply is different from the request length.  I'm
not terribly happy with this solution, but it has the advantage of
being short and simple.

This has been lightly tested by me using my fwhack swiss-army-knife.


Signed-off-by: Jay Fenlason <fenlason@redhat.com>

 drivers/firewire/core-cdev.c        |    2 ++
 drivers/firewire/core-transaction.c |    7 +++++++
 include/linux/firewire.h            |    3 +++
 3 files changed, 12 insertions(+)

--- linux-2.6.34.old/include/linux/firewire.h	2010-05-18 10:42:20.000000000 -0400
+++ linux-2.6.34/include/linux/firewire.h	2010-05-18 10:42:20.000000000 -0400
@@ -319,6 +319,9 @@
 int fw_core_add_address_handler(struct fw_address_handler *handler,
 				const struct fw_address_region *region);
 void fw_core_remove_address_handler(struct fw_address_handler *handler);
+
+extern void fw_set_request_length ( struct fw_request *, u32 );
+
 void fw_send_response(struct fw_card *card,
 		      struct fw_request *request, int rcode);
 void fw_send_request(struct fw_card *card, struct fw_transaction *t,
--- linux-2.6.34.old/drivers/firewire/core-cdev.c	2010-05-18 10:16:46.000000000 -0400
+++ linux-2.6.34/drivers/firewire/core-cdev.c	2010-05-18 10:44:24.000000000 -0400
@@ -764,6 +764,8 @@
 		kfree(r->request);
 		goto out;
 	}
+	/* FIXME: Only allow this on a LOCK_REQUEST? */
+	fw_set_request_length(r->request, a->length);
 	fw_send_response(client->device->card, r->request, a->rcode);
  out:
 	kfree(r);
--- linux-2.6.34.old/drivers/firewire/core-transaction.c	2010-05-18 10:16:46.000000000 -0400
+++ linux-2.6.34/drivers/firewire/core-transaction.c.new	2010-05-18 10:24:53.000000000 -0400
@@ -682,6 +682,11 @@
 	return request;
 }
 
+void fw_set_request_length(struct fw_request *request, u32 length)
+{
+	request->length = length;
+}
+
 void fw_send_response(struct fw_card *card,
 		      struct fw_request *request, int rcode)
 {
@@ -719,6 +724,8 @@
 	destination = HEADER_GET_DESTINATION(p->header[0]);
 	source      = HEADER_GET_SOURCE(p->header[1]);
 
+	if ( tcode == TCODE_LOCK_REQUEST )
+		tcode = 0x10 + HEADER_GET_EXTENDED_TCODE(p->header[3]);
 	spin_lock_irqsave(&address_handler_lock, flags);
 	handler = lookup_enclosing_address_handler(&address_handler_list,
 						   offset, request->length);



