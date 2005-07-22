From: Hakan Ardo <hakan@debian.org>
Subject: Re: 1394b Fiber Optic
Message-ID: <20050722080933.GB20975@kalle.ardoe.net>
References: <20050713142931.GK32480@kalle.ardoe.net> <42D5B8DC.4080008@s5r6.in-berlin.de> <20050714101511.GO32480@kalle.ardoe.net> <42D6CCED.1060903@s5r6.in-berlin.de> <20050715121943.GA26787@kalle.ardoe.net> <42D84219.70406@s5r6.in-berlin.de> <20050718073217.GC26787@kalle.ardoe.net> <42DBFCE9.4060603@s5r6.in-berlin.de> <20050719113055.GD26516@kalle.ardoe.net> <42DD6665.6070909@s5r6.in-berlin.de>
Mime-Version: 1.0
Content-Type: multipart/mixed; boundary="ew6BAiZeqk4r7MaW"
Content-Disposition: inline
In-Reply-To: <42DD6665.6070909@s5r6.in-berlin.de>
Content-Transfer-Encoding: 7bit
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Fri Jul 22 01:10:45 2005
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Stefan Richter <stefanr@s5r6.in-berlin.de>
Cc: linux1394-devel@lists.sourceforge.net

--ew6BAiZeqk4r7MaW
Content-Type: text/plain; charset="iso-8859-1"
Content-Transfer-Encoding: quoted-printable
Content-Disposition: inline

Hi,
here is now a patch adding _speed version of hpsb_send_packet,=20
hpdb_send_packet_and_wait and hpsb_read with an additional parameter to
specify the sending speed (or -1 to use the speed_map). They are used in
nodemgr_bus_read to read at S100. The speed_map is not yet updated (nor
nodemgr_bus_read to read at full speed when possible) as I'm not sure where
that should be done, but if that=C3's easy maybe you can fix it?

Also, I suppose that the original hpdb_* functions could be overloded by
#defines to prevent the extra functioncalls in code complied with such
headderfiles.

I'm leaving tomorrow for a 3 veek vacation, so if anyone get's this done
before that, please let me know, otherwise I'll finnish it when I get back.

Will this fix the "speed should be read from PHY-registers"-problem as well
or is it possible for the PHY speed to be lower than the link-speed?

On Tue, Jul 19, 2005 at 10:45:25PM +0200, Stefan Richter wrote:
> Hakan Ardo wrote:
> >OK, so where is the bus options red?
>=20
> In the nodemgr (node manager) kernel daemon. It is a thread that sits
> there and waits for bus resets. After a bus reset he fetches the config
> ROM (including the bus options) from all nodes, binds drivers to them,
> and performs a few high-level bus management functions. Start studying
> nodemgr at nodemgr_host_thread().
>=20
> It may be a bit difficult to track what nodemgr does how, since he
> heavily relies on the csr1212 library and on Linux' driver core. Lots
> of hooks on hooks and callbacks behind callbacks.
>=20
> For example, nodemgr supplies csr1212 with nodemgr_bus_read() as the
> function for read transactions over FireWire (csr1212 is prepared for
> other IEEE 1212 compliant buses too). It then lets csr1212 fetch and
> cache the config ROM. Nodemgr already accesses the bus options a) to
> show it in sysfs and b) to decide whether a cached ROM from a previous
> bus reset can still be used after the last reset...
>=20
> Anyway. Back to the topic. In my opinion, there should be two things
> implemented:
>=20
> 1. nodemgr_bus_read() should issue read requests at S100 either as long
>    as reading the bus_info_block was not finished (it is the first
>    portion of the ROM that is read), or if a request at higher speed
>    failed.
>=20
> 2. Nodemgr should update the speed map as soon as he obtained the
>    bus_info_block.
>=20
> The 2nd part is easy, but the 1st one is tricky. Currently, hpsb_read()
> which is called by nodemgr_bus_read() trusts the speed map. Actually,
> hpsb_read() eventually calls hpsb_send_packet() --- and this is where
> the speed map is used to specify the transmission speed. So we need
> quite a lot of new code to circumvent hpsb_read()/hpsb_send_packet()
> for forced S100 reads.
>=20
> [...Well, in theory we could do without such additional code:
> nodemgr_bus_read() could still use hpsb_read() but reduce the speed by
> manipulating the speed map. But I advise against it because it would
> either lead into chaos, or to extreme waste of bandwidth while nodemgr
> is active reading ROMs, or both...]
>=20
> I would suggest you simply start by copying code and try out how the
> link speed recognition works for you. Once you have it running, you
> could clean everything up by moving duplicated code into shared helper
> functions. Remember to not change call parameters or behaviour of
> functions that ieee1394 exports for other drivers. (See the end of
> ieee1394_core.c for a taboo list.)
>=20
> There remains a basic problem that cannot be easily solved: Other
> software, be it a driver or userspace software, may try to access the
> node before nodemgr corrected its speed map entry with the link speed.
> I believe this remaining deficit is acceptable. We can lower that risk
> a bit by further optimizations in nodemgr; but that's another story.
> --=20
> Stefan Richter
> -=3D=3D=3D=3D=3D-=3D-=3D-=3D -=3D=3D=3D =3D--=3D=3D
> http://arcgraph.de/sr/
>=20

--=20
Hakan Ardo

--ew6BAiZeqk4r7MaW
Content-Type: text/plain; charset=us-ascii
Content-Disposition: attachment; filename=patch

Index: ieee1394_core.c
===================================================================
--- ieee1394_core.c	(revision 1299)
+++ ieee1394_core.c	(working copy)
@@ -505,6 +505,10 @@
  */
 int hpsb_send_packet(struct hpsb_packet *packet)
 {
+	return hpsb_send_packet_speed(packet,-1);
+}
+int hpsb_send_packet_speed(struct hpsb_packet *packet,int speed)
+{
 	struct hpsb_host *host = packet->host;
 
         if (host->is_shutdown)
@@ -512,6 +516,8 @@
 	if (host->in_bus_reset ||
 	    (packet->generation != get_hpsb_generation(host)))
                 return -EAGAIN;
+	if (speed<-1 || speed>IEEE1394_SPEED_MAX)
+		return -EINVAL;
 
         packet->state = hpsb_queued;
 
@@ -556,10 +562,14 @@
         }
 
         if (packet->type == hpsb_async && packet->node_id != ALL_NODES) {
-                packet->speed_code =
-                        host->speed_map[NODEID_TO_NODE(host->node_id) * 64
-                                       + NODEID_TO_NODE(packet->node_id)];
-        }
+		if (speed==-1) {  
+                	packet->speed_code =
+                        	host->speed_map[NODEID_TO_NODE(host->node_id) * 64
+                                	       + NODEID_TO_NODE(packet->node_id)];
+		} else {
+		  packet->speed_code=speed;
+		}
+	}
 
 #ifdef CONFIG_IEEE1394_VERBOSEDEBUG
         switch (packet->speed_code) {
@@ -591,12 +601,16 @@
 
 int hpsb_send_packet_and_wait(struct hpsb_packet *packet)
 {
+	return hpsb_send_packet_and_wait_speed(packet,-1);
+}
+int hpsb_send_packet_and_wait_speed(struct hpsb_packet *packet,int speed)
+{
 	struct completion done;
 	int retval;
 
 	init_completion(&done);
 	hpsb_set_packet_complete_task(packet, complete_packet, &done);
-	retval = hpsb_send_packet(packet);
+	retval = hpsb_send_packet_speed(packet,speed);
 	if (retval == 0)
 		wait_for_completion(&done);
 
@@ -1230,7 +1244,9 @@
 EXPORT_SYMBOL(hpsb_free_packet);
 EXPORT_SYMBOL(hpsb_send_phy_config);
 EXPORT_SYMBOL(hpsb_send_packet);
+EXPORT_SYMBOL(hpsb_send_packet_speed);
 EXPORT_SYMBOL(hpsb_send_packet_and_wait);
+EXPORT_SYMBOL(hpsb_send_packet_and_wait_speed);
 EXPORT_SYMBOL(hpsb_reset_bus);
 EXPORT_SYMBOL(hpsb_bus_reset);
 EXPORT_SYMBOL(hpsb_selfid_received);
@@ -1250,6 +1266,7 @@
 EXPORT_SYMBOL(hpsb_make_phypacket);
 EXPORT_SYMBOL(hpsb_make_isopacket);
 EXPORT_SYMBOL(hpsb_read);
+EXPORT_SYMBOL(hpsb_read_speed);
 EXPORT_SYMBOL(hpsb_write);
 EXPORT_SYMBOL(hpsb_packet_success);
 
Index: ieee1394_core.h
===================================================================
--- ieee1394_core.h	(revision 1299)
+++ ieee1394_core.h	(working copy)
@@ -116,12 +116,14 @@
  * on failure.
  */
 int hpsb_send_packet(struct hpsb_packet *packet);
+int hpsb_send_packet_speed(struct hpsb_packet *packet,int speed);
 
 /*
  * Queue packet for transmitting, and block until the transaction
  * completes. Return 0 on success, negative errno on failure.
  */
 int hpsb_send_packet_and_wait(struct hpsb_packet *packet);
+int hpsb_send_packet_and_wait_speed(struct hpsb_packet *packet,int speed);
 
 /* Initiate bus reset on the given host.  Returns 1 if bus reset already in
  * progress, 0 otherwise. */
Index: ieee1394_transactions.c
===================================================================
--- ieee1394_transactions.c	(revision 1299)
+++ ieee1394_transactions.c	(working copy)
@@ -20,6 +20,7 @@
 #include "ieee1394_types.h"
 #include "hosts.h"
 #include "ieee1394_core.h"
+#include "ieee1394_transactions.h"
 #include "highlevel.h"
 #include "nodemgr.h"
 
@@ -468,6 +469,11 @@
 int hpsb_read(struct hpsb_host *host, nodeid_t node, unsigned int generation,
 	      u64 addr, quadlet_t *buffer, size_t length)
 {
+	return hpsb_read_speed(host,node,generation,addr,buffer,length,-1);
+}
+int hpsb_read_speed(struct hpsb_host *host, nodeid_t node, unsigned int generation,
+		    u64 addr, quadlet_t *buffer, size_t length, int speed)
+{
         struct hpsb_packet *packet;
         int retval = 0;
 
@@ -483,7 +489,7 @@
         }
 
 	packet->generation = generation;
-        retval = hpsb_send_packet_and_wait(packet);
+        retval = hpsb_send_packet_and_wait_speed(packet,speed);
 	if (retval < 0)
 		goto hpsb_read_fail;
 
@@ -504,7 +510,6 @@
         return retval;
 }
 
-
 int hpsb_write(struct hpsb_host *host, nodeid_t node, unsigned int generation,
 	       u64 addr, quadlet_t *buffer, size_t length)
 {
Index: ieee1394_transactions.h
===================================================================
--- ieee1394_transactions.h	(revision 1299)
+++ ieee1394_transactions.h	(working copy)
@@ -51,6 +51,8 @@
  */
 int hpsb_read(struct hpsb_host *host, nodeid_t node, unsigned int generation,
 	      u64 addr, quadlet_t *buffer, size_t length);
+int hpsb_read_speed(struct hpsb_host *host, nodeid_t node, unsigned int generation,
+		    u64 addr, quadlet_t *buffer, size_t length, int speed);
 int hpsb_write(struct hpsb_host *host, nodeid_t node, unsigned int generation,
 	       u64 addr, quadlet_t *buffer, size_t length);
 
Index: nodemgr.c
===================================================================
--- nodemgr.c	(revision 1299)
+++ nodemgr.c	(working copy)
@@ -65,8 +65,8 @@
 	int i, ret = 0;
 
 	for (i = 0; i < 3; i++) {
-		ret = hpsb_read(ci->host, ci->nodeid, ci->generation, addr,
-				buffer, length);
+		ret = hpsb_read_speed(ci->host, ci->nodeid, ci->generation, addr,
+				      buffer, length, IEEE1394_SPEED_100);
 		if (!ret)
 			break;
 

--ew6BAiZeqk4r7MaW--



