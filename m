Message-ID: <B24387D33D980A478A2BE113479D3D46C2D187@SERVER-FILE-4>
From: =?iso-8859-1?Q?H=E4nel_Matthias?= <mhaenel@baumeroptronic.de>
Subject: [PATCH] nodemgr safety
Date: Tue, 22 Aug 2006 11:12:28 +0200
MIME-Version: 1.0
Content-Type: text/plain; charset="iso-8859-1"
Content-Transfer-Encoding: quoted-printable
List-Id: <linux1394-devel.lists.sourceforge.net>
To: linux1394-devel@lists.sourceforge.net

Hi,

today we have found a problem in the nodemgr code. It seems that=20
there are more force_root packets than necessary. This causes=20
problems under certain circumstances since our software performs
it's own gap count optimization witch is lost after the force_root
is performed. In this case the Host (PC) is already IRM and=20
force_root is not necessary. We actually, did not test this patch
by now. What do you think about this minor optimization?

--- ieee1394_orig/nodemgr.c	Mon Aug  7 06:18:54 2006
+++ ieee1394/nodemgr.c	Tue Aug 22 11:00:17 2006
@@ -1541,7 +1541,8 @@
 			   (CSR_REGISTER_BASE | CSR_BROADCAST_CHANNEL),
 			   &bc, sizeof(quadlet_t));
=20
-	if (status < 0 || !(be32_to_cpu(bc) & 0x80000000)) {
+	if (status < 0 || !(be32_to_cpu(bc) & 0x80000000)
+            && host->irm_id !=3D host->node_id ) {
 		/* The current irm node does not have a valid
BROADCAST_CHANNEL
 		 * register and we do, so reset the bus with force_root set
*/
 		HPSB_DEBUG("Current remote IRM is not 1394a-2000 compliant,
resetting...");

best regards=20
Matthias H=E4nel=20
_________________________________=20

Matthias H=E4nel
Softwareentwickler / software engineer
Internet: www.baumeroptronic.de=20



