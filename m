Subject: Re: ip1394: eth1: Could not allocate isochronous receive context
	for the broadcast channel
From: Steve Kinneberg <kberg@pobox.com>
In-Reply-To: <20040716134145.GA801@suse.de>
References: <20040716134145.GA801@suse.de>
Message-Id: <1090021160.2729.7.camel@dell>
Mime-Version: 1.0
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Fri Jul 16 16:40:01 2004
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Olaf Hering <olh@suse.de>
Cc: linux1394-devel@lists.sourceforge.net

Olaf,
Could you try the following patch?  If my understanding of the problem
is correct, it should clear up the problem some people, including
yourself, are having.  What I believe is the problem is that rawiso
cannot handle buffer allocations where the receive buffer exceeds
PAGE_SIZE.  This patch simply limits the receive buffer size so that it
does not exceed PAGE_SIZE.  The long term fix is to change rawiso so
that it is not limited by PAGE_SIZE.


Index: eth1394.c
===================================================================
--- eth1394.c   (revision 1233)
+++ eth1394.c   (working copy)
@@ -218,14 +218,15 @@
 {
        struct eth1394_priv *priv = dev->priv;
        int ret = 0;
+        unsigned int iso_buf_size = ETHER1394_GASP_BUFFERS *
+            min((unsigned int)(2 * (1 << (priv->host->csr.max_rec + 1))),
+                (unsigned int)PAGE_SIZE);
  
        /* Something bad happened, don't even try */
        if (priv->bc_state == ETHER1394_BC_ERROR) {
                /* we'll try again */
                priv->iso = hpsb_iso_recv_init(priv->host,
-                                              ETHER1394_GASP_BUFFERS * 2 *
-                                              (1 << (priv->host->csr.max_rec +
-                                                     1)),
+                                               iso_buf_size,
                                               ETHER1394_GASP_BUFFERS,
                                               priv->broadcast_channel,
                                               HPSB_ISO_DMA_PACKET_PER_BUFFER,
@@ -558,6 +559,9 @@
        struct eth1394_priv *priv;
        static int version_printed = 0;
        u64 fifo_addr;
+        unsigned int iso_buf_size = ETHER1394_GASP_BUFFERS *
+            min((unsigned int)(2 * (1 << (host->csr.max_rec + 1))),
+                (unsigned int)PAGE_SIZE);
  
        if (!(host->config_roms & HPSB_CONFIG_ROM_ENTRY_IP1394))
                return;
@@ -622,8 +626,7 @@
         * be checked when the eth device is opened. */
        priv->broadcast_channel = host->csr.broadcast_channel & 0x3f;
  
-       priv->iso = hpsb_iso_recv_init(host, (ETHER1394_GASP_BUFFERS * 2 *
-                                             (1 << (host->csr.max_rec + 1))),
+       priv->iso = hpsb_iso_recv_init(host, iso_buf_size,
                                       ETHER1394_GASP_BUFFERS,
                                       priv->broadcast_channel,
                                       HPSB_ISO_DMA_PACKET_PER_BUFFER,




On Fri, 2004-07-16 at 06:41, Olaf Hering wrote:
> I'm trying to connect an older G4 and a G5 directly, and use eth1394.
> On the G5 I get this in dmesg, and the link does not work:
> 
> ieee1394: Initialized config rom entry `ip1394'
> ohci1394: $Rev: 1232 $ Ben Collins <bcollins@debian.org>
> PCI: Enabling device 0001:03:0e.0 (0000 -> 0002)
> ohci1394: fw-host0: Unexpected PCI resource length of 1000!
> ohci1394: fw-host0: OHCI-1394 1.0 (PCI): IRQ=[40]  MMIO=[80200000-802007ff]  Max Packet=[4096]
> ieee1394: Host added: ID:BUS[0-00:1023]  GUID[000a95fffea65d66]
> ieee1394: Node added: ID:BUS[0-01:1023]  GUID[000a27fffee2f33e]
> NET: Registered protocol family 10
> Disabled Privacy Extensions on device c0310d80(lo)
> IPv6 over IPv4 tunneling driver
> nfs warning: mount version older than kernel
> ip1394: $Rev: 1233 $ Ben Collins <bcollins@debian.org>
> ip1394: eth1: IEEE-1394 IPv4 over 1394 Ethernet (fw-host0)
> ip1394: eth1: Could not allocate isochronous receive context for the broadcast channel
> nfs warning: mount version older than kernel
> nfs warning: mount version older than kernel
> nfs warning: mount version older than kernel
> ip1394: eth1: Could not allocate isochronous receive context for the broadcast channel
> ip1394: eth1: Could not allocate isochronous receive context for the broadcast channel
> 
> 
> looks like others get it also on recent powerbooks. Is the chip not
> fully supported? 
> 2.6.5 runs on the G4, the G5 runs 2.6.8-rc1-bk5 32bit.
-- 
Steve Kinneberg




