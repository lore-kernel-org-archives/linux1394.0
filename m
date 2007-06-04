From: "Carlos E. Ugarte" <Carlos.E.Ugarte.1@gsfc.nasa.gov>
Subject: fix to ether1394_tx in ether1394.c
Date: Mon, 4 Jun 2007 11:49:19 -0400
Message-ID: <000d01c7a6bf$ea15f3a0$be41dae0$@E.Ugarte.1@gsfc.nasa.gov>
MIME-Version: 1.0
Content-Language: en-us
Content-Type: text/plain;
	charset="US-ASCII"
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: linux1394-devel@lists.sourceforge.net

Greetings,

This patch fixes a problem that occurs when packets cannot be sent across
the ieee1394 bus and we return NETDEV_TX_BUSY in the net driver "hard start
xmit" routine ether1394_tx. When we return NETDEV_TX_BUSY the stack will
call ether1394_tx again with the same skb. So we need to restore the header
to look like it did before we munged it for xmit over ieee1394.

Thanks,

Carlos Ugarte
NASA Goddard Spaceflight Center
Greenbelt, MD






--- linux-2.6.18.8RedHawk4.2/drivers/ieee1394/eth1394.c.orig	2007-06-04
10:37:53.000000000 -0400
+++ linux-2.6.18.8RedHawk4.2/drivers/ieee1394/eth1394.c	2007-06-04
10:56:45.000000000 -0400
@@ -1660,6 +1660,7 @@ static int ether1394_tx (struct sk_buff 
 {
 	gfp_t kmflags = in_interrupt() ? GFP_ATOMIC : GFP_KERNEL;
 	struct eth1394hdr *eth;
+	struct eth1394hdr eth1394_hdr_buf;
 	struct eth1394_priv *priv = netdev_priv(dev);
 	__be16 proto;
 	unsigned long flags;
@@ -1695,8 +1696,9 @@ static int ether1394_tx (struct sk_buff 
 		goto fail;
 	}
 
-	/* Get rid of the fake eth1394 header, but save a pointer */
-	eth = (struct eth1394hdr*)skb->data;
+	/* Get rid of the fake eth1394 header, first make a copy*/
+	/* Note: we might need to rebuild the header on tx failure*/
+	eth = (struct eth1394hdr*) memcpy((void*) &eth1394_hdr_buf,(void*)
skb->data,sizeof(eth1394_hdr_buf));
 	skb_pull(skb, ETH1394_HLEN);
 
 	proto = eth->h_proto;
@@ -1774,6 +1776,15 @@ static int ether1394_tx (struct sk_buff 
 		if (dest_node == (LOCAL_BUS | ALL_NODES))
 			goto fail;
 
+		/* At this point we want to restore the packet.
*/
+		/* When we return here with NETDEV_TX_BUSY we will get
another */
+		/* entrance in this routine with the same skb and we need it
*/
+		/* to look the same. So we pull 4 more bytes then build the
*/
+		/* header again.
*/
+
+		skb_pull(skb, 4);  
+		ether1394_header(skb,dev,ntohs(eth->h_proto),eth->h_dest,
0,0);
+
 		/* Most failures of ether1394_send_packet are recoverable.
*/
 		netif_stop_queue(dev);
 		priv->wake_node = dest_node;





