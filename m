From: Hakan Ardo <hakan@debian.org>
Subject: Re: 1394b Fiber Optic
Message-ID: <20050718102616.GD26787@kalle.ardoe.net>
References: <20050713142931.GK32480@kalle.ardoe.net> <42D5B8DC.4080008@s5r6.in-berlin.de> <20050714101511.GO32480@kalle.ardoe.net> <42D6CCED.1060903@s5r6.in-berlin.de> <20050715121943.GA26787@kalle.ardoe.net> <42D83EFF.7040700@s5r6.in-berlin.de>
Mime-Version: 1.0
Content-Type: multipart/mixed; boundary="NzB8fVQJ5HfG6fxh"
Content-Disposition: inline
In-Reply-To: <42D83EFF.7040700@s5r6.in-berlin.de>
Content-Transfer-Encoding: 7bit
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Mon Jul 18 03:29:27 2005
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Stefan Richter <stefanr@s5r6.in-berlin.de>
Cc: linux1394-devel@lists.sourceforge.net

--NzB8fVQJ5HfG6fxh
Content-Type: text/plain; charset="iso-8859-1"
Content-Transfer-Encoding: quoted-printable
Content-Disposition: inline

Hi,
I've now tried to send some remote access packages from
hpsb_selfid_complete, but I'm getting no responces, please see attached
patch. Is this a good place for sending those packages? Am I using the
package sending interface correctly?

  Thanx!

On Sat, Jul 16, 2005 at 12:55:59AM +0200, Stefan Richter wrote:
> (I removed linux1394-user from the recipients.)
>=20
> Hakan Ardo wrote:
> >I patched the ieee1394 driver to never use more than 400MBit/s, and now I
> >can access my camera! But I would realy want a better solution so maybe =
you
> >could point me to some specs of those "PHY port registers", and where in=
=20
> >the
> >driver they should be red, and I'll have a try at ticking this problem of
> >your todo-list.
>=20
> 1.) How to support 1394b PHYs properly
>=20
> As already discussed by Manfred and Kristian, there are different ways
> to solve it. You just took the shortest route that works for you. The
> cleanest solution that will work for all will probably be to initially
> assume S100 for 1394b self-IDs, then read the PHY register and update
> the speed map.
>=20
> As soon as somebody implemented the standards compliant procedure we
> can either enable it always, or disable it and provide a module load
> parameter to enable it. The latter choice could keep thing smooth for
> users of S800 equipment.
>=20
> I will omit the problem of nodes with link speed < PHY speed in this
> post since its solution would be a bit different.
>=20
>=20
> 2.) The spec
>=20
> 1394b table 16-4: self-ID packet fields
> field 'sp' =3D PHY_SPEED: The value 3 means that speed capabilities are
> reported in PHY port registers. A PHY that complies with 1394b always
> puts this value into its self-ID.
>=20
> 1394a clause 4.3.4: PHY packets
> 64 bits sized packets, are always sent at S100
>=20
> 1394a clause 4.3.4.4.2: format of remote access packet
> for requests to read a PHY register
>=20
> 1394a clause 4.3.4.4.3: format remote reply packet
> For responses to remote access packets. PHYs must reply at a deadline of
> 0.06...0.44=B5s after reception of a remote access packet.
>=20
> Unlike normal asynchronous requests and responses, remote access packets
> and corresponding remote reply packets do not constitute true
> transactions. They lack transaction labels.
>=20
> 1394b clause 15.1: PHY register map
> Note: The max_speed field at address 0x3 as described in 1394a clause 5B.1
> (the speed that the PHY supports globally) is no longer used by 1394b
> PHYs. The speeds of all (connected and active) ports have to be read one
> after another from the port status page.
>=20
> 1394b clause 15.1.1: port status page
> Contains three speed entries for each port: cable_speed =3D capability of
> the attached cable (requires some hardware means to determine this);
> max_port_speed =3D speed at which the port is allowed to operate in Beta
> mode (the new signaling scheme of 1394b); negotiated_speed =3D maximum
> speed negotiated between this PHY and the other PHY connected to this por=
t.
> We could take negotiated_speed.
>=20
> Notify me if you need further information.
>=20
>=20
> 3.) Overview of the drivers
>=20
> You probably know that we have
>  - low level (ohci1394, pcilynx), interfaces with the hardware;
>  - mid level (ieee1394), a layer inbetween with transaction management,
>    partial bus management, association of devices with high level
>    drivers;
>  - high level (raw1394 universal driver and protocol drivers like
>    video1394, sbp2, eth1394).
>=20
> The necessary changes will not affect high level except that high level
> cannot assume anymore that the speed map won't change some time after a
> bus reset was completed. I don't know if such an assumption was made
> anywhere though, or whether software in or above high level ever cares
> about the speed map at all.
>=20
> The mid level needs to be extended for the stepwise computation of the
> speed map.
>=20
> The API between low level and mid level needs to be extended by a means to
> pass PHY packets up from low to mid level, and the two low level drivers
> have to feed this interface.
>=20
>=20
> 4.) Possible implementation
>=20
> ieee1394_core.c: Add a handler for received remote reply packets and
> export its symbol, similar to the hpsb_selfid_received() and
> hpsb_selfid_complete() handlers. Or instead of a new handler, extend
> hpsb_packet_received().
>=20
> ohci1394.c: In dma_rcv_tasklet(), call ieee1394_core's new or extended
> handler for PHY packets.
>=20
> pcilynx.c: I don't know how PCILynx could pass up PHY packets. Maybe it
> already does so when it calls hpsb_packet_received()?
>=20
> In build_speed_map(), assume S100 for all PHYs which have a PHY_SPEED
> of 0x3 in their self-ID.
>=20
> Send as much remote access packets as needed to read the negotiated_speed
> of _one_ port at each cable hop that was affected by the 0x3 =3D S100
> assumption. I am not sure right now what the best place is to emit the
> remote access packets.
>=20
> In the new handler for received PHY packets (only remote reply packets
> for now), re-calculate the speed map as soon as a remote reply packet
> arrives. I don't know if this requires a buffer of all negotiated_speed
> values that were gathered so far after the last bus reset. _If_ a buffer
> is required, its size should match the number of cable hops that end in
> one or two 1394b ports. The buffer should be (de- and re-)allocated in
> build_speed_map().
>=20
> (If a buffer is used, the re-calculation of the speed map could be
> deferred to when all necessary negotiated_speed fields were read. But I
> don't think that's wise because if one PHY does not reply as expected,
> we risk to run big portions of the bus or the entire bus at S100 all the
> time. I hope repeated re-calculation of the speed map is not too costly.)
>=20
>=20
> Still inclined to implement this?  :-)
>=20
> (And I thought the 1394b amendment didn't impose many new requirements
> on software, only on hardware...)
> --=20
> Stefan Richter
> -=3D=3D=3D=3D=3D-=3D-=3D-=3D -=3D=3D=3D =3D----
> http://arcgraph.de/sr/
>=20

--=20
Hakan Ardo

--NzB8fVQJ5HfG6fxh
Content-Type: text/plain; charset=us-ascii
Content-Disposition: attachment; filename=patch

Index: ieee1394_core.c
===================================================================
--- ieee1394_core.c	(revision 1299)
+++ ieee1394_core.c	(working copy)
@@ -314,6 +314,7 @@
                         if (sid->port2 == 0x3) cldcnt[n]++;
 
                         speedcap[n] = sid->speed;
+                        if (speedcap[n]==3) speedcap[n]=0;
                         n--;
                 }
         }
@@ -348,6 +349,40 @@
 }
 
 
+int hpsb_send_phy_remote_access(struct hpsb_host *host, int phyid)
+{
+	struct hpsb_packet *packet;
+	int retval = 0;
+
+	if (phyid >= ALL_NODES || phyid < 0) {
+		HPSB_DEBUG("Invalid Parameter: phyid = %d ", phyid);
+		return -EINVAL;
+	}
+
+	packet = hpsb_alloc_packet(0);
+	if (!packet)
+		return -ENOMEM;
+
+	packet->host = host;
+	packet->header_size = 8;
+	packet->data_size = 0;
+	packet->expect_response = 0;
+	packet->no_waiter = 0;
+	packet->type = hpsb_raw;
+
+	packet->header[0] = 0;
+	packet->header[0] |= (phyid << 24) | (5 << 18) | (1 << 8);
+	packet->header[1] = ~packet->header[0];
+
+	packet->generation = get_hpsb_generation(host);
+
+	HPSB_DEBUG("Sending PHY remote access to %d",phyid);
+	retval = hpsb_send_packet(packet);
+	hpsb_free_packet(packet);
+
+	return retval;
+}
+
 void hpsb_selfid_received(struct hpsb_host *host, quadlet_t sid)
 {
         if (host->in_bus_reset) {
@@ -361,6 +396,9 @@
 
 void hpsb_selfid_complete(struct hpsb_host *host, int phyid, int isroot)
 {
+	struct selfid *sid;	
+	int rest_of_selfids;
+
 	if (!host->in_bus_reset)
 		HPSB_NOTICE("SelfID completion called outside of bus reset!");
 
@@ -402,7 +440,16 @@
 	}
 	atomic_inc(&host->generation);
 	host->in_bus_reset = 0;
-        highlevel_host_reset(host);
+	highlevel_host_reset(host);
+
+	rest_of_selfids = host->selfid_count;
+	sid = (struct selfid *)host->topology_map;
+	while (rest_of_selfids--) {
+		if (sid->phy_id != host->id && !sid->extended && sid->speed==3) 
+			hpsb_send_phy_remote_access(host, sid->phy_id);
+		sid++;
+	}
+
 }
 
 
@@ -563,6 +610,10 @@
 
 #ifdef CONFIG_IEEE1394_VERBOSEDEBUG
         switch (packet->speed_code) {
+        case 3:
+                dump_packet("send packet 800:", packet->header,
+                            packet->header_size);
+                break;
         case 2:
                 dump_packet("send packet 400:", packet->header,
                             packet->header_size);
Index: ohci1394.c
===================================================================
--- ohci1394.c	(revision 1299)
+++ ohci1394.c	(working copy)
@@ -2738,12 +2738,9 @@
 
 			hpsb_packet_received(ohci->host, d->spb,
 					     length-4, ack);
+		} else {
+		  DBGMSG("Got phy packet ctx=%d 0x%.8x ... discarded", d->ctx,d->spb[0]);
 		}
-#ifdef OHCI1394_DEBUG
-		else
-			PRINT (KERN_DEBUG, "Got phy packet ctx=%d ... discarded",
-			       d->ctx);
-#endif
 
 	       	rescount = le32_to_cpu(d->prg_cpu[idx]->status) & 0xffff;
 

--NzB8fVQJ5HfG6fxh--



