Message-ID: <3FAAB517.40303@metrowerks.com>
From: Quinn Jensen <jensenq@metrowerks.com>
Reply-To: Quinn Jensen <jensenq@metrowerks.com>
MIME-Version: 1.0
Subject: PATCH for oops in eth1394
Content-Type: multipart/mixed;
 boundary="------------000509010605030700030800"
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Thu Nov  6 12:56:01 2003
List-Id: <linux1394-devel.lists.sourceforge.net>
To: bcollins@debian.org
Cc: linux1394-devel@lists.sourceforge.net, Joel Apisdorf <japisdorf@xtremespectrum.com>, Hu Tao <a2587c@email.mot.com>, Fred Liu <fred.liu@motorola.com>

This is a multi-part message in MIME format.
--------------000509010605030700030800
Content-Type: text/plain; charset=us-ascii; format=flowed
Content-Transfer-Encoding: 7bit

Ben,

Please have a look at this.  It fixes
an oops we were seeing in eth1394.

Best regards,

Quinn Jensen


--------------000509010605030700030800
Content-Type: text/plain;
 name="eth1394-fix.patch"
Content-Transfer-Encoding: 7bit
Content-Disposition: inline;
 filename="eth1394-fix.patch"

Index: eth1394.c
===================================================================
--- eth1394.c	(revision 1026)
+++ eth1394.c	(working copy)
@@ -1125,7 +1125,7 @@
 
 	nready = hpsb_iso_n_ready(iso);
 	for (i = 0; i < nready; i++) {
-		struct hpsb_iso_packet_info *info = &iso->infos[iso->first_packet + i];
+		struct hpsb_iso_packet_info *info = &iso->infos[(iso->first_packet + i) % iso->buf_packets];
 		data = (quadlet_t*) (iso->data_buf.kvirt + info->offset);
 
 		/* skip over GASP header */

--------------000509010605030700030800--




