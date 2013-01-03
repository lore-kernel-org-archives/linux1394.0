From: Stephan Gatzka <stephan.gatzka@gmail.com>
Subject: [PATCH] IPv6 over firewire test patch.
Date: Thu,  3 Jan 2013 19:13:43 +0100
Message-Id: <1357236823-2784-1-git-send-email-stephan.gatzka@gmail.com>
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 8bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: linux1394-devel@lists.sourceforge.net
Cc: stefanr@s5r6.in-berlin.de


Signed-off-by: Stephan Gatzka <stephan.gatzka@gmail.com>
---
 drivers/firewire/net.c   |  109 +++++++++++++++++++++++++++-------------------
 include/linux/firewire.h |   39 +++++++++++++++++
 include/net/ndisc.h      |   27 +++++++++++-
 net/ipv6/ndisc.c         |   67 ++++++++++++++++++++--------
 4 files changed, 179 insertions(+), 63 deletions(-)

diff --git a/drivers/firewire/net.c b/drivers/firewire/net.c
index e7a711f5..b446a54 100644
--- a/drivers/firewire/net.c
+++ b/drivers/firewire/net.c
@@ -14,8 +14,11 @@
 #include <linux/firewire.h>
 #include <linux/firewire-constants.h>
 #include <linux/highmem.h>
+#include <linux/icmpv6.h>
 #include <linux/in.h>
+#include <linux/in6.h>
 #include <linux/ip.h>
+#include <linux/ipv6.h>
 #include <linux/jiffies.h>
 #include <linux/mod_devicetable.h>
 #include <linux/module.h>
@@ -27,7 +30,9 @@
 #include <linux/spinlock.h>
 
 #include <asm/unaligned.h>
+// TODO: remove header
 #include <net/arp.h>
+#include <net/ndisc.h>
 
 /* rx limits */
 #define FWNET_MAX_FRAGMENTS		30 /* arbitrary, > TX queue depth */
@@ -149,50 +154,11 @@ struct fwnet_partial_datagram {
 static DEFINE_MUTEX(fwnet_device_mutex);
 static LIST_HEAD(fwnet_device_list);
 
-struct fwnet_device {
-	struct list_head dev_link;
-	spinlock_t lock;
-	enum {
-		FWNET_BROADCAST_ERROR,
-		FWNET_BROADCAST_RUNNING,
-		FWNET_BROADCAST_STOPPED,
-	} broadcast_state;
-	struct fw_iso_context *broadcast_rcv_context;
-	struct fw_iso_buffer broadcast_rcv_buffer;
-	void **broadcast_rcv_buffer_ptrs;
-	unsigned broadcast_rcv_next_ptr;
-	unsigned num_broadcast_rcv_ptrs;
-	unsigned rcv_buffer_size;
-	/*
-	 * This value is the maximum unfragmented datagram size that can be
-	 * sent by the hardware.  It already has the GASP overhead and the
-	 * unfragmented datagram header overhead calculated into it.
-	 */
-	unsigned broadcast_xmt_max_payload;
-	u16 broadcast_xmt_datagramlabel;
-
-	/*
-	 * The CSR address that remote nodes must send datagrams to for us to
-	 * receive them.
-	 */
-	struct fw_address_handler handler;
-	u64 local_fifo;
-
-	/* Number of tx datagrams that have been queued but not yet acked */
-	int queued_datagrams;
-
-	int peer_count;
-	struct list_head peer_list;
-	struct fw_card *card;
-	struct net_device *netdev;
-};
-
 struct fwnet_peer {
 	struct list_head peer_link;
 	struct fwnet_device *dev;
 	u64 guid;
 	u64 fifo;
-	__be32 ip;
 
 	/* guarded by dev->lock */
 	struct list_head pd_list; /* received partial datagrams */
@@ -568,8 +534,6 @@ static int fwnet_finish_incoming_packet(struct net_device *net,
 				peer->speed = sspd;
 			if (peer->max_payload > max_payload)
 				peer->max_payload = max_payload;
-
-			peer->ip = arp1394->sip;
 		}
 		spin_unlock_irqrestore(&dev->lock, flags);
 
@@ -606,6 +570,60 @@ static int fwnet_finish_incoming_packet(struct net_device *net,
 			memcpy(arp_ptr, net->dev_addr, sizeof(u64));
 	}
 
+	if (ether_type == ETH_P_IPV6) {
+		struct ipv6hdr *ipv6_hdr = (struct ipv6hdr *)skb->data;
+		print_hex_dump_bytes("recv ipv6: ", DUMP_PREFIX_OFFSET, skb->data, skb->len);
+		if (ipv6_hdr->nexthdr == IPPROTO_ICMPV6) {
+			struct icmp6hdr *icmp6h = (struct icmp6hdr *)(skb->data + sizeof(struct ipv6hdr));
+			if (icmp6h->icmp6_type == NDISC_NEIGHBOUR_SOLICITATION ||
+			    icmp6h->icmp6_type == NDISC_NEIGHBOUR_ADVERTISEMENT) {
+				struct nd_msg *nd_msg = (struct nd_msg *)(icmp6h);
+				struct ndisc_options ndopts;
+				u32 ndoptlen = skb->tail - nd_msg->opt;
+				if (ndisc_parse_options(nd_msg->opt, ndoptlen, &ndopts)) {
+					struct rfc3146_ll_addr_option *llao = NULL;
+					if (ndopts.nd_opts_src_lladdr) {
+						llao = (struct rfc3146_ll_addr_option *)ndisc_opt_addr_data(ndopts.nd_opts_src_lladdr, net);
+					} else if (ndopts.nd_opts_tgt_lladdr) {
+						llao = (struct rfc3146_ll_addr_option *)ndisc_opt_addr_data(ndopts.nd_opts_tgt_lladdr, net);
+					}
+					if (llao != NULL) {
+						unsigned long flags;
+						struct fwnet_peer *peer;
+						u64 fifo_addr;
+						u64 peer_guid;
+						unsigned sspd;
+						u16 max_payload;
+
+						sspd = llao->sspd;
+						max_payload = fwnet_max_payload(llao->max_rec, sspd);
+						peer_guid = get_unaligned_be64(&llao->node_uniq_id);
+						printk(KERN_ERR "fwnet: got llao! peer: %llx, max_rec: %x sspd: %x\n", peer_guid, llao->max_rec, sspd);
+						fifo_addr = (u64)get_unaligned_be32(&llao->fifo_hi) << 16
+							| get_unaligned_be16(&llao->fifo_lo);
+
+						spin_lock_irqsave(&dev->lock, flags);
+						peer = fwnet_peer_find_by_guid(dev, peer_guid);
+						if (peer) {
+							printk(KERN_ERR "fwnet: peer found!\n");
+							peer->fifo = fifo_addr;
+							if (peer->speed > sspd)
+								peer->speed = sspd;
+							if (peer->max_payload > max_payload)
+								peer->max_payload = max_payload;
+						} else {
+							printk(KERN_ERR "fwnet: peer not found!\n");
+						}
+						spin_unlock_irqrestore(&dev->lock, flags);
+					}
+				} else {
+					printk(KERN_ERR "fwnet: parsed options failed!\n");
+				}
+
+			}
+		}
+	}
+
 	/* Now add the ethernet header. */
 	guid = cpu_to_be64(dev->card->guid);
 	if (dev_hard_header(skb, net, ether_type,
@@ -1319,13 +1337,16 @@ static netdev_tx_t fwnet_tx(struct sk_buff *skb, struct net_device *net)
 		ptask->generation  = 0;
 		ptask->dest_node   = IEEE1394_ALL_NODES;
 		ptask->speed       = SCODE_100;
+		printk(KERN_ERR "have to send GASP\n");
 	} else {
 		__be64 guid = get_unaligned((__be64 *)hdr_buf.h_dest);
 		u8 generation;
 
 		peer = fwnet_peer_find_by_guid(dev, be64_to_cpu(guid));
-		if (!peer || peer->fifo == FWNET_NO_FIFO_ADDR)
+		if (!peer || peer->fifo == FWNET_NO_FIFO_ADDR) {
+			printk(KERN_ERR "no peer found to send!\n");
 			goto fail;
+		}
 
 		generation         = peer->generation;
 		dest_node          = peer->node_id;
@@ -1387,6 +1408,7 @@ static netdev_tx_t fwnet_tx(struct sk_buff *skb, struct net_device *net)
 	ptask->max_payload = max_payload;
 	ptask->enqueued    = 0;
 
+	printk(KERN_ERR "Now sendig packet!\n");
 	fwnet_send_packet(ptask);
 
 	return NETDEV_TX_OK;
@@ -1473,7 +1495,6 @@ static int fwnet_add_peer(struct fwnet_device *dev,
 	peer->dev = dev;
 	peer->guid = (u64)device->config_rom[3] << 32 | device->config_rom[4];
 	peer->fifo = FWNET_NO_FIFO_ADDR;
-	peer->ip = 0;
 	INIT_LIST_HEAD(&peer->pd_list);
 	peer->pdg_size = 0;
 	peer->datagram_label = 0;
@@ -1592,8 +1613,6 @@ static int fwnet_remove(struct device *_dev)
 	mutex_lock(&fwnet_device_mutex);
 
 	net = dev->netdev;
-	if (net && peer->ip)
-		arp_invalidate(net, peer->ip);
 
 	fwnet_remove_peer(peer, dev);
 
diff --git a/include/linux/firewire.h b/include/linux/firewire.h
index 191501a..b96a15b 100644
--- a/include/linux/firewire.h
+++ b/include/linux/firewire.h
@@ -8,6 +8,7 @@
 #include <linux/kref.h>
 #include <linux/list.h>
 #include <linux/mutex.h>
+#include <linux/netdevice.h>
 #include <linux/spinlock.h>
 #include <linux/sysfs.h>
 #include <linux/timer.h>
@@ -442,6 +443,44 @@ struct fw_iso_context {
 	void *callback_data;
 };
 
+struct fwnet_device {
+	struct list_head dev_link;
+	spinlock_t lock;
+	enum {
+		FWNET_BROADCAST_ERROR,
+		FWNET_BROADCAST_RUNNING,
+		FWNET_BROADCAST_STOPPED,
+	} broadcast_state;
+	struct fw_iso_context *broadcast_rcv_context;
+	struct fw_iso_buffer broadcast_rcv_buffer;
+	void **broadcast_rcv_buffer_ptrs;
+	unsigned broadcast_rcv_next_ptr;
+	unsigned num_broadcast_rcv_ptrs;
+	unsigned rcv_buffer_size;
+	/*
+	 * This value is the maximum unfragmented datagram size that can be
+	 * sent by the hardware.  It already has the GASP overhead and the
+	 * unfragmented datagram header overhead calculated into it.
+	 */
+	unsigned broadcast_xmt_max_payload;
+	u16 broadcast_xmt_datagramlabel;
+
+	/*
+	 * The CSR address that remote nodes must send datagrams to for us to
+	 * receive them.
+	 */
+	struct fw_address_handler handler;
+	u64 local_fifo;
+
+	/* Number of tx datagrams that have been queued but not yet acked */
+	int queued_datagrams;
+
+	int peer_count;
+	struct list_head peer_list;
+	struct fw_card *card;
+	struct net_device *netdev;
+};
+
 struct fw_iso_context *fw_iso_context_create(struct fw_card *card,
 		int type, int channel, int speed, size_t header_size,
 		fw_iso_callback_t callback, void *callback_data);
diff --git a/include/net/ndisc.h b/include/net/ndisc.h
index 23b3a7c..017c53e 100644
--- a/include/net/ndisc.h
+++ b/include/net/ndisc.h
@@ -90,6 +90,17 @@ struct nd_opt_hdr {
 	__u8		nd_opt_len;
 } __packed;
 
+/* This struct describes the source/target link layer option (without
+ * option header) for IPv6 over firewire (RFC3146)
+ */
+struct rfc3146_ll_addr_option {
+	__be64 node_uniq_id;
+	u8 max_rec;
+	u8 sspd;
+	__be32 fifo_hi;
+	__be16 fifo_lo;
+} __packed;
+
 /* ND options */
 struct ndisc_options {
 	struct nd_opt_hdr *nd_opt_array[__ND_OPT_ARRAY_MAX];
@@ -127,13 +138,27 @@ static int ndisc_addr_option_pad(unsigned short type)
 	}
 }
 
+static inline int ndisc_opt_addr_space(struct net_device *dev)
+{
+	printk(KERN_ERR "ndisc_opt_addr_space: dev->name: %s, dev->type %d, addr_len: %d\n", dev->name, dev->type, dev->addr_len);
+	switch (dev->type) {
+	case ARPHRD_IEEE1394:
+		return NDISC_OPT_SPACE(sizeof(struct rfc3146_ll_addr_option));
+	default:
+		return NDISC_OPT_SPACE(dev->addr_len +
+			ndisc_addr_option_pad(dev->type));
+	}
+}
+
 static inline u8 *ndisc_opt_addr_data(struct nd_opt_hdr *p,
 				      struct net_device *dev)
 {
 	u8 *lladdr = (u8 *)(p + 1);
 	int lladdrlen = p->nd_opt_len << 3;
 	int prepad = ndisc_addr_option_pad(dev->type);
-	if (lladdrlen != NDISC_OPT_SPACE(dev->addr_len + prepad))
+	printk(KERN_ERR "ndisc_opt_addr_data lladdrlen: %d\n", lladdrlen);
+	printk(KERN_ERR "ndisc_opt_addr_data SPACE: %d\n", ndisc_opt_addr_space(dev));
+	if (lladdrlen != ndisc_opt_addr_space(dev))
 		return NULL;
 	return lladdr + prepad;
 }
diff --git a/net/ipv6/ndisc.c b/net/ipv6/ndisc.c
index 6574175..035c770 100644
--- a/net/ipv6/ndisc.c
+++ b/net/ipv6/ndisc.c
@@ -72,6 +72,9 @@
 #include <linux/netfilter.h>
 #include <linux/netfilter_ipv6.h>
 
+#include <linux/firewire.h>
+#include <asm/unaligned.h>
+
 /* Set to 3 to get tracing... */
 #define ND_DEBUG 1
 
@@ -143,29 +146,56 @@ struct neigh_table nd_tbl = {
 	.gc_thresh3 =	1024,
 };
 
-static inline int ndisc_opt_addr_space(struct net_device *dev)
+static u8 *ndisc_fill_addr_option(u8 *opt, int type, void *data,
+				  struct net_device *dev)
 {
-	return NDISC_OPT_SPACE(dev->addr_len + ndisc_addr_option_pad(dev->type));
-}
+	struct fwnet_device *fw_dev;
+	int data_len = dev->addr_len;
+	unsigned short addr_type = dev->type;
 
-static u8 *ndisc_fill_addr_option(u8 *opt, int type, void *data, int data_len,
-				  unsigned short addr_type)
-{
 	int pad   = ndisc_addr_option_pad(addr_type);
-	int space = NDISC_OPT_SPACE(data_len + pad);
+	int space = ndisc_opt_addr_space(dev);
 
+	printk(KERN_ERR "Filling ao for: %s, dev->type: %d, type: %d, space: %d, pad: %d\n", dev->name, dev->type, type, space, pad);
 	opt[0] = type;
 	opt[1] = space>>3;
+	opt += 2;
+	space -= 2;
+
+	if (addr_type == ARPHRD_IEEE1394) {
+		struct rfc3146_ll_addr_option *llao =
+			(struct rfc3146_ll_addr_option *)opt;
+		fw_dev = netdev_priv(dev);
+		printk(KERN_ERR "ao for firewire, space (wo hdr):  %d opt: %p\n", space, opt);
+
+		memcpy(&llao->node_uniq_id, data, data_len);
+		llao->max_rec = fw_dev->card->max_receive;
+		printk(KERN_ERR "ao for firewire, max_rec:  %x\n", llao->max_rec);
+		llao->sspd = fw_dev->card->link_speed;
+		printk(KERN_ERR "ao for firewire, speed:  %x\n", llao->sspd);
+		put_unaligned_be32(fw_dev->local_fifo >> 16,
+			&llao->fifo_hi);
+		put_unaligned_be16(fw_dev->local_fifo & 0xffff,
+			&llao->fifo_lo);
+		opt += sizeof(*llao);
+		space -= sizeof(*llao);
+		printk(KERN_ERR "after filling ao for firewire, space:  %d opt: %p\n", space, opt);
+
+	} else {
+		memset(opt, 0, pad);
+		opt   += pad;
+		space -= pad;
 
-	memset(opt + 2, 0, pad);
-	opt   += pad;
-	space -= pad;
+		memcpy(opt, data, data_len);
+		opt += data_len;
+		space -= data_len;
+		print_hex_dump_bytes("fill ao: ", DUMP_PREFIX_OFFSET, data, data_len);
+	}
 
-	memcpy(opt+2, data, data_len);
-	data_len += 2;
-	opt += data_len;
-	if ((space -= data_len) > 0)
+	if (space > 0) {
+		printk(KERN_ERR "have to fill with 0: %d\n", space);
 		memset(opt, 0, space);
+	}
 	return opt + space;
 }
 
@@ -263,6 +293,8 @@ struct ndisc_options *ndisc_parse_options(u8 *opt, int opt_len,
 	return ndopts;
 }
 
+EXPORT_SYMBOL(ndisc_parse_options);
+
 int ndisc_mc_map(const struct in6_addr *addr, char *buf, struct net_device *dev, int dir)
 {
 	switch (dev->type) {
@@ -420,8 +452,7 @@ static struct sk_buff *ndisc_build_skb(struct net_device *dev,
 	}
 
 	if (llinfo)
-		ndisc_fill_addr_option(opt, llinfo, dev->dev_addr,
-				       dev->addr_len, dev->type);
+		ndisc_fill_addr_option(opt, llinfo, dev->dev_addr, dev);
 
 	hdr->icmp6_cksum = csum_ipv6_magic(saddr, daddr, len,
 					   IPPROTO_ICMPV6,
@@ -702,6 +733,7 @@ static void ndisc_recv_ns(struct sk_buff *skb)
 	if (ndopts.nd_opts_src_lladdr) {
 		lladdr = ndisc_opt_addr_data(ndopts.nd_opts_src_lladdr, dev);
 		if (!lladdr) {
+			printk(KERN_ERR "NS: invalid link-layer address length\n");
 			ND_PRINTK(2, warn,
 				  "NS: invalid link-layer address length\n");
 			return;
@@ -804,6 +836,7 @@ static void ndisc_recv_ns(struct sk_buff *skb)
 			     NEIGH_UPDATE_F_WEAK_OVERRIDE|
 			     NEIGH_UPDATE_F_OVERRIDE);
 	if (neigh || !dev->header_ops) {
+		printk(KERN_ERR "send na for dev %s\n", dev->name);
 		ndisc_send_na(dev, neigh, saddr, &msg->target,
 			      is_router,
 			      1, (ifp != NULL && inc), inc);
@@ -1477,7 +1510,7 @@ void ndisc_send_redirect(struct sk_buff *skb, const struct in6_addr *target)
 
 	if (ha)
 		opt = ndisc_fill_addr_option(opt, ND_OPT_TARGET_LL_ADDR, ha,
-					     dev->addr_len, dev->type);
+		                             dev);
 
 	/*
 	 *	build redirect option and copy skb over to the new packet.
-- 
1.7.9.5




