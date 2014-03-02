Date: Sun, 2 Mar 2014 14:44:03 +0100
From: Stefan Richter <stefanr@s5r6.in-berlin.de>
Subject: [PATCH] firewire: ohci: fix probe failure with Agere/LSI controllers
Message-ID: <20140302144403.35bd35bd@stein>
In-Reply-To: <53132516.9020003@hurleysoftware.com>
References: <1393277903-4161-1-git-send-email-peter@hurleysoftware.com>
	<1393340264-5537-1-git-send-email-peter@hurleysoftware.com>
	<20140302125259.0bdc6f4d@stein>
	<53132516.9020003@hurleysoftware.com>
Mime-Version: 1.0
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Peter Hurley <peter@hurleysoftware.com>, linux1394-devel@lists.sourceforge.net
Cc: Jay Fenlason <fenlason@redhat.com>

Since commit bd972688eb24
"firewire: ohci: Fix 'failed to read phy reg' on FW643 rev8",
there is a high chance that firewire-ohci fails to initialize any
LSI n=C3=A9e Agere controller.
https://bugzilla.kernel.org/show_bug.cgi?id=3D65151

Peter Hurley points out the reason:  IEEE 1394a:2000 clause 5A.1 (or
IEEE 1394:2008 clause 17.2.1) say:  "The PHY shall insure that no more
than 10 ms elapse from the reassertion of LPS until the interface is
reset.  The link shall not assert LReq until the reset is complete."
In other words, the link needs to give the PHY at least 10 ms to get
the interface operational.

With just the msleep(1) in bd972688eb24, the first read_phy_reg()
during ohci_enable() may happen before the phy-link interface reset was
finished, and fail.  Due to the high variability of msleep(n) with small
n, this failure was not fully reproducible, and not apparent at all with
low CONFIG_HZ setting.

On the other hand, with msleep(50) like before bd972688eb24, the first
read_phy_reg() during ohci_enable() would happen too late for at least
some revisions of Agere controllers.

Reported-by: Mikhail Gavrilov
Reported-by: Jay Fenlason <fenlason@redhat.com>
Reported-by: Clemens Ladisch <clemens@ladisch.de>
Reported-by: Peter Hurley <peter@hurleysoftware.com>
Cc: stable@vger.kernel.org # v3.10+
Signed-off-by: Stefan Richter <stefanr@s5r6.in-berlin.de>
---
Briefly tested with my FW643e card which was never affected by the
regression nor by the issue which bd972688eb24 was to address, and
tested a dozen times with my Mac mini with FW323 which was affected by
the regression with roughly 25% probability.

I tested only the probe path after cold boot and warm boot, but not the
PM resume path.

Peter, please have a look whether this is adequate as a -stable fix before
your more extensive rework, and whether I got the changelog right.

 drivers/firewire/ohci.c |   10 +++++++---
 1 file changed, 7 insertions(+), 3 deletions(-)

--- a/drivers/firewire/ohci.c
+++ b/drivers/firewire/ohci.c
@@ -2309,13 +2309,17 @@ static int ohci_enable(struct fw_card *c
 		  OHCI1394_HCControl_postedWriteEnable);
 	flush_writes(ohci);
=20
-	if (!(ohci->quirks & QUIRK_PHY_LCTRL_TIMEOUT))
+	if (ohci->quirks & QUIRK_PHY_LCTRL_TIMEOUT)
+		usleep_range(12500, 15000);
+	else
 		msleep(50);
=20
-	for (lps =3D 0, i =3D 0; !lps && i < 150; i++) {
-		msleep(1);
+	for (i =3D 0; i < 150; i++) {
 		lps =3D reg_read(ohci, OHCI1394_HCControlSet) &
 		      OHCI1394_HCControl_LPS;
+		if (lps)
+			break;
+		usleep_range(1000, 1500);
 	}
=20
 	if (!lps) {

--=20
Stefan Richter
-=3D=3D=3D=3D=3D-=3D=3D=3D=3D- --=3D=3D ---=3D-
http://arcgraph.de/sr/



