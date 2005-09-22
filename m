Message-Id: <20050922232529.521197000@conifer.conscoop.ottawa.on.ca>
References: <20050922232437.426645000@conifer.conscoop.ottawa.on.ca>
From: scjody@modernduck.com
Subject: [patch 06/10] Make eth1394 match Linus
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Thu Sep 22 16:28:19 2005
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 8bit
Content-Disposition: inline; filename=eth1394_match_kernel.patch
List-Id: <linux1394-devel.lists.sourceforge.net>
To: linux1394-devel@lists.sourceforge.net

eth1394: We decided to work around the rawiso problem a different way.  This
patch makes SVN match the changes sent to akpm + Linus.

Signed-off-by: Ben Collins <bcollins@debian.org>                                
Signed-off-by: Jody McIntyre <scjody@steamballoon.com>

Index: ieee1394/eth1394.c
===================================================================
--- ieee1394.orig/eth1394.c
+++ ieee1394/eth1394.c
@@ -221,9 +221,7 @@ static int ether1394_open (struct net_de
 	if (priv->bc_state == ETHER1394_BC_ERROR) {
 		/* we'll try again */
 		priv->iso = hpsb_iso_recv_init(priv->host,
-					       ETHER1394_GASP_BUFFERS * 2 *
-					       // XXX Workaround limitation in rawiso
-					       min(2048, (1 << (priv->host->csr.max_rec + 1))),
+					       ETHER1394_ISO_BUF_SIZE,
 					       ETHER1394_GASP_BUFFERS,
 					       priv->broadcast_channel,
 					       HPSB_ISO_DMA_PACKET_PER_BUFFER,
@@ -635,9 +633,8 @@ static void ether1394_add_host (struct h
 	 * be checked when the eth device is opened. */
 	priv->broadcast_channel = host->csr.broadcast_channel & 0x3f;
 
-	priv->iso = hpsb_iso_recv_init(host, (ETHER1394_GASP_BUFFERS * 2 * 
-				       // XXX workaround for limitation in rawiso
-				       min(2048, (1 << (priv->host->csr.max_rec + 1)))),
+	priv->iso = hpsb_iso_recv_init(host,
+				       ETHER1394_ISO_BUF_SIZE,
 				       ETHER1394_GASP_BUFFERS,
 				       priv->broadcast_channel,
 				       HPSB_ISO_DMA_PACKET_PER_BUFFER,
Index: ieee1394/eth1394.h
===================================================================
--- ieee1394.orig/eth1394.h
+++ ieee1394/eth1394.h
@@ -44,6 +44,12 @@
 
 #define ETHER1394_GASP_BUFFERS 16
 
+/* rawiso buffer size - due to a limitation in rawiso, we must limit each
+ * GASP buffer to be less than PAGE_SIZE. */
+#define ETHER1394_ISO_BUF_SIZE	ETHER1394_GASP_BUFFERS *                        \
+				   min((unsigned int)PAGE_SIZE,                 \
+				       2 * (1U << (priv->host->csr.max_rec + 1)))
+
 /* Node set == 64 */
 #define NODE_SET			(ALL_NODES + 1)
 

--



