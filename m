Subject: PATCH: Enhanced IRM capabilities
From: Steve Kinneberg <kinnebergsteve@acmsystems.com>
Message-Id: <1037739463.5309.282.camel@stevek>
Mime-Version: 1.0
Content-Type: multipart/mixed; boundary="=-J8gLXsdgIjEtZeFV6SLR"
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Tue Nov 19 12:59:04 2002
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Linux1394dev <linux1394-devel@lists.sourceforge.net>
Cc: Ben Collins <bcollins@debian.org>

--=-J8gLXsdgIjEtZeFV6SLR
Content-Type: text/plain
Content-Transfer-Encoding: 7bit

This patch adds some of the functionality that a 1394a-2000 Enhanced IRM
node must do.  Specifically, it checks if the current IRM has the same
capabilities as the local node, and will issue a bus reset with the
force root flag set so that the local node will become the root node and
thus the IRM.  This behavior is specified in 8.4.2.3 of 1394a-2000. 
Also, if the local node is the IRM, it sets the valid bit in the
broadcast_channel register and performs a broadcast write to all other
nodes.

This patch does require the CSR patch that Ben has already applied to
the trunk.

This patch gets the Linux 1394 stack closer to being a true IRM with
respect to IEEE 1394a-2000.  Another item needed for true IRM capability
is setting the generation field in the bus_info_block to non-zero.  I do
not currently know if this is done properly in the stack yet.  Dealing
with the generation field in a compliant manner looks as though it might
be a bit hairy.

-- 
Steve Kinneberg
ACM Systems
3034 Gold Canal Drive
Rancho Cordova, CA  95670
Phone: (916) 463-7987
Email: kinnebergsteve@acmsystems.com

--=-J8gLXsdgIjEtZeFV6SLR
Content-Disposition: attachment; filename=nodemgr.patch
Content-Type: text/x-patch; name=nodemgr.patch; charset=ISO-8859-1
Content-Transfer-Encoding: quoted-printable

--- trunk-693/nodemgr.c	Tue Oct 22 13:31:23 2002
+++ ieee1394/nodemgr.c	Tue Nov 19 12:18:44 2002
@@ -1211,6 +1211,49 @@
 	return;
 }
=20
+/* As an Enhanced IRM per IEEE 1394a-2000, we need to inform all the other
+ * nodes of the broadcast channel.  (Really we're only setting the validity
+ * bit). */
+static void nodemgr=5Fdo=5Firm=5Fduties(struct hpsb=5Fhost *host)
+{
+	quadlet=5Ft bc;
+       =20
+	if (!host->is=5Firm) return;
+
+	host->csr.broadcast=5Fchannel |=3D 0x40000000;  /* set validity bit */
+
+	bc =3D cpu=5Fto=5Fbe32(host->csr.broadcast=5Fchannel);
+
+	hpsb=5Fwrite(host, LOCAL=5FBUS | ALL=5FNODES, get=5Fhpsb=5Fgeneration(hos=
t),
+		   (CSR=5FREGISTER=5FBASE | CSR=5FBROADCAST=5FCHANNEL),
+		   &bc, sizeof(quadlet=5Ft));
+}
+
+/* We need to ensure that if we are not the IRM, that the IRM node is capa=
ble of
+ * everything we can do, otherwise issue a bus reset and try to become the=
 IRM
+ * ourselves. */
+static int nodemgr=5Fcheck=5Firm=5Fcapability(struct hpsb=5Fhost *host)
+{
+	quadlet=5Ft bc;
+	int status;
+
+	if (host->is=5Firm) return 0;
+
+	status =3D hpsb=5Fread(host, LOCAL=5FBUS | (host->irm=5Fid),
+			   get=5Fhpsb=5Fgeneration(host),
+			   (CSR=5FREGISTER=5FBASE | CSR=5FBROADCAST=5FCHANNEL),
+			   &bc, sizeof(quadlet=5Ft));
+
+	if(status < 0 || !(be32=5Fto=5Fcpu(bc) & 0x80000000)) {
+		/* The root node does not have a valid BROADCAST=5FCHANNEL
+		 * register and we do, so reset the bus with force=5Froot set */
+		HPSB=5FINFO("remote IRM node does not have a valid BROADCAST=5FCHANNEL r=
egister, resetting...");
+		hpsb=5Freset=5Fbus(host, LONG=5FRESET=5FFORCE=5FROOT);
+		return 1;
+	}
+	return 0;
+}
+
 static int nodemgr=5Fhost=5Fthread(void *=5F=5Fhi)
 {
 	struct host=5Finfo *hi =3D (struct host=5Finfo *)=5F=5Fhi;
@@ -1224,6 +1267,12 @@
 	 * happens when we get a bus reset. */
 	while (!down=5Finterruptible(&hi->reset=5Fsem) &&
 	       !down=5Finterruptible(&nodemgr=5Fserialize)) {
+		if(nodemgr=5Fcheck=5Firm=5Fcapability(hi->host)) {
+			up(&nodemgr=5Fserialize);
+			continue; /* don't do anything else, we're resetting */
+		}
+		nodemgr=5Fdo=5Firm=5Fduties(hi->host);
+
 		nodemgr=5Fnode=5Fprobe(hi->host);
 		up(&nodemgr=5Fserialize);
 	}

--=-J8gLXsdgIjEtZeFV6SLR--




