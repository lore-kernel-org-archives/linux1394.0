From: Jim Radford <radford@indigita.com>
Subject: Re: [PATCH] fix highlevel read/writes across address space boundaries
Message-ID: <20030412005503.GA16307@indigita.com>
References: <20030324145409.GA4608@control2.indigita.com> <20030324161226.GO29859@phunnypharm.org>
Mime-Version: 1.0
In-Reply-To: <20030324161226.GO29859@phunnypharm.org>
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Fri Apr 11 17:56:03 2003
Content-Type: text/plain; charset=us-ascii
Content-Transfer-Encoding: 8bit
Content-Disposition: inline
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Ben Collins <bcollins@debian.org>
Cc: linux1394-devel@lists.sourceforge.net

On Mon, Mar 24, 2003 at 11:12:26AM -0500, Ben Collins wrote:
> On Mon, Mar 24, 2003 at 06:54:09AM -0800, Jim Radford wrote:
> > BTW, Would you accept a patch that converts the hpsb_address_ops read
> >      and write functions (like arm_read, etc.) to accept a u8* instead
> >      of a quadlet_t*?  They generically get passed non byte aligned
> >      buffers with non mod 4 lengths.  On some architectures, like arm,
> >      you can't even dereference u32 pointers like this without checking
> >      first or you will get silent memory corruption, so I think it
> >      is misleading to call them quadlet_t*.

> How about accepting void *, and we can cast a local var to u8*. This
> will make it easy for callers to pass any sort of pointers without
> casting, and we take on the responsibility of doing the casting.

Sure, void * fine since the main users generally just memcpy anyway.

In the places where we cast to quadlet_t * I added a check for the
pointer to be aligned.  It generally should be in the places that do
it since the buffer comes aligned out of the packet which is, but
technically it doesn't have to be since the access could come from an
operation that crossed allocation boundaries.

-Jim

Index: raw1394.c
===================================================================
--- raw1394.c	(revision 862)
+++ raw1394.c	(working copy)
@@ -83,10 +83,10 @@
 static atomic_t iso_buffer_size;
 static const int iso_buffer_max = 4 * 1024 * 1024; /* 4 MB */
 
-static int arm_read (struct hpsb_host *host, int nodeid, quadlet_t *buffer,
+static int arm_read (struct hpsb_host *host, int nodeid, void *buffer,
              u64 addr, unsigned int length, u16 flags);
 static int arm_write (struct hpsb_host *host, int nodeid, int destid,
-              quadlet_t *data, u64 addr, unsigned int length, u16 flags);
+              void *data, u64 addr, unsigned int length, u16 flags);
 static int arm_lock (struct hpsb_host *host, int nodeid, quadlet_t *store,
              u64 addr, quadlet_t data, quadlet_t arg, int ext_tcode, u16 flags);
 static int arm_lock64 (struct hpsb_host *host, int nodeid, octlet_t *store,
@@ -888,8 +888,8 @@
         return sizeof(struct raw1394_request);
 }
 
-static int arm_read (struct hpsb_host *host, int nodeid, quadlet_t *buffer,
-             u64 addr, unsigned int length, u16 flags)
+static int arm_read (struct hpsb_host *host, int nodeid, void *buffer,
+                     u64 addr, unsigned int length, u16 flags)
 {
         struct pending_request *req;
         struct list_head *lh;
@@ -1025,7 +1026,7 @@
 }
 
 static int arm_write (struct hpsb_host *host, int nodeid, int destid,
-              quadlet_t *data, u64 addr, unsigned int length, u16 flags)
+                      void *data, u64 addr, unsigned int length, u16 flags)
 {
         struct pending_request *req;
         struct list_head *lh;
Index: eth1394.c
===================================================================
--- eth1394.c	(revision 862)
+++ eth1394.c	(working copy)
@@ -554,10 +554,9 @@
  * ethernet header, and fill it with some of our other fields. This is
  * an incoming packet from the 1394 bus.  */
 static int ether1394_write (struct hpsb_host *host, int srcid, int destid,
-			    quadlet_t *data, u64 addr, unsigned int len, u16 fl)
+			    void *data, u64 addr, unsigned int len, u16 fl)
 {
 	struct sk_buff *skb;
-	char *buf = (char *)data;
 	unsigned long flags;
 	struct net_device *dev = ether1394_find_dev (host);
 	struct eth1394_priv *priv;
@@ -582,7 +581,7 @@
 
 	skb_reserve(skb, (dev->hard_header_len + 15) & ~15);
 
-	memcpy (skb_put (skb, len), buf, len);
+	memcpy (skb_put (skb, len), data, len);
 
 	/* Write metadata, and then pass to the receive level */
 	skb->dev = dev;
Index: sbp2.c
===================================================================
--- sbp2.c	(revision 862)
+++ sbp2.c	(working copy)
@@ -2699,7 +2699,7 @@
  * This function deals with status writes from the SBP-2 device
  */
 static int sbp2_handle_status_write(struct hpsb_host *host, int nodeid, int destid,
-				    quadlet_t *data, u64 addr, unsigned int length, u16 fl)
+				    void *data, u64 addr, unsigned int length, u16 fl)
 {
 	struct sbp2scsi_host_info *hi = NULL;
 	struct scsi_id_instance_data *scsi_id = NULL;
Index: highlevel.c
===================================================================
--- highlevel.c	(revision 862)
+++ highlevel.c	(working copy)
@@ -304,7 +304,7 @@
                                 rcode = RCODE_TYPE_ERROR;
                         }
 
-			(u8 *)data += partlength;
+                        (u8 *)data += partlength;
                         length -= partlength;
                         addr += partlength;
 
@@ -345,12 +345,12 @@
 
                         if (as->op->write != NULL) {
                                 rcode = as->op->write(host, nodeid, destid,
-						      data, addr, partlength, flags);
+                                                      data, addr, partlength, flags);
                         } else {
                                 rcode = RCODE_TYPE_ERROR;
                         }
 
-			(u8 *)data += partlength;
+                        (u8 *)data += partlength;
                         length -= partlength;
                         addr += partlength;
 
Index: sbp2.h
===================================================================
--- sbp2.h	(revision 862)
+++ sbp2.h	(working copy)
@@ -517,7 +517,7 @@
 static int sbp2_reconnect_device(struct sbp2scsi_host_info *hi, struct scsi_id_instance_data *scsi_id); 
 static int sbp2_logout_device(struct sbp2scsi_host_info *hi, struct scsi_id_instance_data *scsi_id); 
 static int sbp2_handle_status_write(struct hpsb_host *host, int nodeid, int destid,
-				    quadlet_t *data, u64 addr, unsigned int length, u16 flags);
+				    void *data, u64 addr, unsigned int length, u16 flags);
 static int sbp2_agent_reset(struct sbp2scsi_host_info *hi, struct scsi_id_instance_data *scsi_id, u32 flags);
 static int sbp2_create_command_orb(struct sbp2scsi_host_info *hi, 
 				   struct scsi_id_instance_data *scsi_id,
Index: highlevel.h
===================================================================
--- highlevel.h	(revision 862)
+++ highlevel.h	(working copy)
@@ -79,10 +79,10 @@
            later case, no response will be sent and the driver, that handled the request
            will send the response itself
         */
-        int (*read) (struct hpsb_host *host, int nodeid, quadlet_t *buffer,
+        int (*read) (struct hpsb_host *host, int nodeid, void *buffer,
                      u64 addr, unsigned int length, u16 flags);
         int (*write) (struct hpsb_host *host, int nodeid, int destid,
-		      quadlet_t *data, u64 addr, unsigned int length, u16 flags);
+		      void *data, u64 addr, unsigned int length, u16 flags);
 
         /* Lock transactions: write results of ext_tcode operation into
          * *store. */
@@ -111,7 +111,7 @@
 int highlevel_read(struct hpsb_host *host, int nodeid, void *data,
                    u64 addr, unsigned int length, u16 flags);
 int highlevel_write(struct hpsb_host *host, int nodeid, int destid,
-		    void *data, u64 addr, unsigned int length, u16 flags);
+                    void *data, u64 addr, unsigned int length, u16 flags);
 int highlevel_lock(struct hpsb_host *host, int nodeid, quadlet_t *store,
                    u64 addr, quadlet_t data, quadlet_t arg, int ext_tcode, u16 flags);
 int highlevel_lock64(struct hpsb_host *host, int nodeid, octlet_t *store,
Index: cmp.c
===================================================================
--- cmp.c	(revision 862)
+++ cmp.c	(working copy)
@@ -198,14 +198,15 @@
 	kfree(ch);
 }
 
-static int pcr_read(struct hpsb_host *host, int nodeid, quadlet_t *buf,
+static int pcr_read(struct hpsb_host *host, int nodeid, void *_buf,
 		    u64 addr, unsigned int length, u16 flags)
 {
 	int csraddr = addr - CSR_REGISTER_BASE;
 	int plug;
 	struct cmp_host *ch;
-	
-	if (length != 4)
+	quadlet_t *buf = (quadlet_t *)_buf;
+
+	if (length != 4 || (addr | (int)buf) & 0x3)
 		return RCODE_TYPE_ERROR;
 
 	ch = lookup_cmp_host(host);
Index: csr.c
===================================================================
--- csr.c	(revision 862)
+++ csr.c	(working copy)
@@ -151,7 +151,7 @@
 
 
 /* Read topology / speed maps and configuration ROM */
-static int read_maps(struct hpsb_host *host, int nodeid, quadlet_t *buffer,
+static int read_maps(struct hpsb_host *host, int nodeid, void *buffer,
                      u64 addr, unsigned int length, u16 fl)
 {
         int csraddr = addr - CSR_REGISTER_BASE;
@@ -180,14 +180,15 @@
 
 #define out if (--length == 0) break
 
-static int read_regs(struct hpsb_host *host, int nodeid, quadlet_t *buf,
+static int read_regs(struct hpsb_host *host, int nodeid, void *_buf,
                      u64 addr, unsigned int length, u16 flags)
 {
         int csraddr = addr - CSR_REGISTER_BASE;
         int oldcycle;
         quadlet_t ret;
+        quadlet_t *buf = (quadlet_t *)_buf;
         
-        if ((csraddr | length) & 0x3)
+        if ((csraddr | length | (int)buf) & 0x3)
                 return RCODE_TYPE_ERROR;
 
         length /= 4;
@@ -295,11 +296,13 @@
 }
 
 static int write_regs(struct hpsb_host *host, int nodeid, int destid,
-		      quadlet_t *data, u64 addr, unsigned int length, u16 flags)
+		      void *_data, u64 addr, unsigned int length, u16 flags)
 {
         int csraddr = addr - CSR_REGISTER_BASE;
+        quadlet_t *data = (quadlet_t *)_data;
+
         
-        if ((csraddr | length) & 0x3)
+        if ((csraddr | length | (int)data) & 0x3)
                 return RCODE_TYPE_ERROR;
 
         length /= 4;
@@ -619,7 +622,7 @@
 }
 
 static int write_fcp(struct hpsb_host *host, int nodeid, int dest,
-		     quadlet_t *data, u64 addr, unsigned int length, u16 flags)
+                     void *data, u64 addr, unsigned int length, u16 flags)
 {
         int csraddr = addr - CSR_REGISTER_BASE;
 
@@ -628,10 +631,10 @@
 
         switch (csraddr) {
         case CSR_FCP_COMMAND:
-                highlevel_fcp_request(host, nodeid, 0, (u8 *)data, length);
+                highlevel_fcp_request(host, nodeid, 0, data, length);
                 break;
         case CSR_FCP_RESPONSE:
-                highlevel_fcp_request(host, nodeid, 1, (u8 *)data, length);
+                highlevel_fcp_request(host, nodeid, 1, data, length);
                 break;
         default:
                 return RCODE_TYPE_ERROR;




