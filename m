Subject: Re: 2.5.67-mm3: Bad: scheduling while atomic with IEEE1394 then
	hard freeze ( lockup on CPU0)
From: Steve Kinneberg <kberg@pobox.com>
In-Reply-To: <1050544059.13844.8.camel@localhost.localdomain>
References: <20030416000501.342c216f.philippe.gramoulle@mmania.com>
	 <20030415160530.2520c61c.akpm@digeo.com>
	 <20030416004933.GI16706@phunnypharm.org>
	 <20030416184528.19c20372.philippe.gramoulle@mmania.com>
	 <1050514375.589.1843.camel@stevek>
	 <20030417003031.2b603167.philippe.gramoulle@mmania.com>
	 <1050536111.1899.2246.camel@stevek>
	 <20030417015209.1da13235.philippe.gramoulle@mmania.com>
	 <1050541342.1903.2387.camel@stevek> <1050541758.1899.2394.camel@stevek>
	 <20030417033206.14a82a15.philippe.gramoulle@mmania.com>
	 <1050544059.13844.8.camel@localhost.localdomain>
Content-Type: multipart/mixed; boundary="=-HNI4eUErOc6dCqg6aFBV"
Message-Id: <1050545614.13844.23.camel@localhost.localdomain>
Mime-Version: 1.0
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Wed Apr 16 19:20:28 2003
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Philippe =?ISO-8859-1?Q?Gramoull=E9?= <philippe.gramoulle@mmania.com>
Cc: Steve Kinneberg <kinnebergsteve@acmsystems.com>, Ben Collins <bcollins@debian.org>, linux1394 <linux1394-devel@lists.sourceforge.net>

--=-HNI4eUErOc6dCqg6aFBV
Content-Type: text/plain
Content-Transfer-Encoding: 7bit

Ok, I've got a patch that compiles now with my copy of 2.5.67. 
(Hopefully, I can wipe the egg off my face now.)


On Wed, 2003-04-16 at 18:47, Steve Kinneberg wrote:
> Sorry, that hack is too screwed up (that's what happens when I rush and
> don't try things out).  I'll try to get one out that actually compiles
> later (maybe tomorrow).
> 

Thanks for giving this a try.

Steve Kinneberg

--=-HNI4eUErOc6dCqg6aFBV
Content-Disposition: attachment; filename=phy_test.patch
Content-Type: text/plain; name=phy_test.patch; charset=UTF-8
Content-Transfer-Encoding: 7bit

--- nodemgr.c.orig	2003-04-16 18:59:06.000000000 -0700
+++ nodemgr.c	2003-04-16 18:58:18.000000000 -0700
@@ -1497,6 +1497,39 @@
 		   &bc, sizeof(quadlet_t));
 }
 
+
+static void PHY_test_packet(struct hpsb_host *host)
+{
+	struct hpsb_packet *packet;
+
+	packet = alloc_hpsb_packet(0);
+	if (!packet)
+		return;
+
+	packet->host = host;
+	packet->header_size = 16;
+	packet->data_size = 0;
+	packet->expect_response = 0;
+	packet->no_waiter = 0;
+	packet->type = hpsb_raw;
+	packet->header[0] = NODEID_TO_NODE(host->node_id) << 24 | 1 << 23;
+	packet->header[1] = ~packet->header[0];
+
+	packet->generation = get_hpsb_generation(host);
+
+	HPSB_DEBUG("Sending PHY configuration packet (I hope)...");
+	if (!hpsb_send_packet(packet)) {
+		goto fail;
+	}
+
+	down(&packet->state_change);
+	down(&packet->state_change);
+
+fail:
+	free_hpsb_packet(packet);
+}
+
+
 /* We need to ensure that if we are not the IRM, that the IRM node is capable of
  * everything we can do, otherwise issue a bus reset and try to become the IRM
  * ourselves. */
@@ -1517,6 +1550,9 @@
 		/* The root node does not have a valid BROADCAST_CHANNEL
 		 * register and we do, so reset the bus with force_root set */
 		HPSB_DEBUG("Remote root is not IRM capable, resetting...");
+
+		PHY_test_packet(host);
+
 		hpsb_reset_bus(host, LONG_RESET_FORCE_ROOT);
 		return 0;
 	}

--=-HNI4eUErOc6dCqg6aFBV--




