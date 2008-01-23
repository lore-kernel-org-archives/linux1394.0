Message-ID: <4797AC29.1090101@redhat.com>
Date: Wed, 23 Jan 2008 16:05:45 -0500
From: Jarod Wilson <jwilson@redhat.com>
MIME-Version: 1.0
Subject: [PATCH] firewire: replace subtraction with bitwise and
Content-Type: multipart/mixed; boundary="------------060007080205030708030607"
List-Id: <linux1394-devel.lists.sourceforge.net>
To: linux1394-devel@lists.sourceforge.net

This is a multi-part message in MIME format.
--------------060007080205030708030607
Content-Type: text/plain; charset=ISO-8859-1
Content-Transfer-Encoding: 7bit

Replace an unnecessary subtraction with a bitwise AND when determining the
value of ext_tcode in fw_fill_transaction() to save a cpu cycle or two in a
somewhat critical path. Probably won't make any difference in practice, but
can't hurt.

-- 
Jarod Wilson
jwilson@redhat.com


--------------060007080205030708030607
Content-Type: text/x-patch;
 name="firewire-subtraction-to-and.patch"
Content-Transfer-Encoding: 7bit
Content-Disposition: inline;
 filename="firewire-subtraction-to-and.patch"

Replace an unnecessary subtraction with a bitwise AND when determining the
value of ext_tcode in fw_fill_transaction() to save a cpu cycle or two in a
somewhat critical path.

Signed-off-by: Jarod Wilson <jwilson@redhat.com>

 drivers/firewire/fw-transaction.c |    2 +-
 1 files changed, 1 insertions(+), 1 deletions(-)

diff --git a/drivers/firewire/fw-transaction.c b/drivers/firewire/fw-transaction.c
index 8018c3b..7fcc59d 100644
--- a/drivers/firewire/fw-transaction.c
+++ b/drivers/firewire/fw-transaction.c
@@ -153,7 +153,7 @@ fw_fill_request(struct fw_packet *packet, int tcode, int tlabel,
 	int ext_tcode;
 
 	if (tcode > 0x10) {
-		ext_tcode = tcode - 0x10;
+		ext_tcode = tcode & ~0x10;
 		tcode = TCODE_LOCK_REQUEST;
 	} else
 		ext_tcode = 0;

--------------060007080205030708030607--



