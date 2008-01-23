Message-ID: <4797AA5D.5000106@redhat.com>
Date: Wed, 23 Jan 2008 15:58:05 -0500
From: Jarod Wilson <jwilson@redhat.com>
MIME-Version: 1.0
Subject: [PATCH] firewire: replace rmb() with smp_rmb() in bus_reset_tasklet()
Content-Type: multipart/mixed; boundary="------------010900030207090805090101"
List-Id: <linux1394-devel.lists.sourceforge.net>
To: linux1394-devel@lists.sourceforge.net

This is a multi-part message in MIME format.
--------------010900030207090805090101
Content-Type: text/plain; charset=ISO-8859-1
Content-Transfer-Encoding: 7bit

Not sure if its actually necessary, but for consistency's sake with the
forthcoming patches for the 'giving up on config rom' issue, I'm thinking we
should replace the rmb() calls in fw-ohci.c's bus_reset_tasklet() with
smp_rmb() calls.

Hopefully, this patch comes through in a quoteable format w/my gpg crap turned
off... :)

-- 
Jarod Wilson
jwilson@redhat.com


--------------010900030207090805090101
Content-Type: text/x-patch;
 name="firewire-replace-rmb-with-smb_rmb.patch"
Content-Transfer-Encoding: 7bit
Content-Disposition: inline; filename="firewire-replace-rmb-with-smb_rmb.patch"

Replace rmb() with smp_rmb() in bus_reset_tasklet, for the sake of consistency
with other forthcoming smp_*mb() additions.

Signed-off-by: Jarod Wilson <jwilson@redhat.com>

 drivers/firewire/fw-ohci.c |    4 ++--
 1 files changed, 2 insertions(+), 2 deletions(-)

diff --git a/drivers/firewire/fw-ohci.c b/drivers/firewire/fw-ohci.c
index 7ebad3c..e647825 100644
--- a/drivers/firewire/fw-ohci.c
+++ b/drivers/firewire/fw-ohci.c
@@ -1023,14 +1023,14 @@ static void bus_reset_tasklet(unsigned long data)
 
 	self_id_count = (reg_read(ohci, OHCI1394_SelfIDCount) >> 3) & 0x3ff;
 	generation = (le32_to_cpu(ohci->self_id_cpu[0]) >> 16) & 0xff;
-	rmb();
+	smp_rmb();
 
 	for (i = 1, j = 0; j < self_id_count; i += 2, j++) {
 		if (ohci->self_id_cpu[i] != ~ohci->self_id_cpu[i + 1])
 			fw_error("inconsistent self IDs\n");
 		ohci->self_id_buffer[j] = le32_to_cpu(ohci->self_id_cpu[i]);
 	}
-	rmb();
+	smp_rmb();
 
 	/*
 	 * Check the consistency of the self IDs we just read.  The

--------------010900030207090805090101--



