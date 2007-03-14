From: =?utf-8?q?Kristian_H=C3=B8gsberg?= <krh@redhat.com>
Subject: [PATCH 4/6] Zero out sd->scsi_host if we fail to register with the
	SCSI stack.
Date: Wed, 14 Mar 2007 17:34:56 -0400
Message-Id: <11739081051218-git-send-email-krh@redhat.com>
In-Reply-To: <11739081041564-git-send-email-krh@redhat.com>
References: <11739080981462-git-send-email-krh@redhat.com>
	<1173908104316-git-send-email-krh@redhat.com>
	<11739081041564-git-send-email-krh@redhat.com>
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 8bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Stefan Richter <stefanr@s5r6.in-berlin.de>
Cc: linux1394-devel <linux1394-devel@lists.sourceforge.net>


Signed-off-by: Kristian HÃ¸gsberg <krh@redhat.com>
---
 drivers/firewire/fw-sbp2.c |    2 ++
 1 files changed, 2 insertions(+), 0 deletions(-)

diff --git a/drivers/firewire/fw-sbp2.c b/drivers/firewire/fw-sbp2.c
index 2e5479b..0c87724 100644
--- a/drivers/firewire/fw-sbp2.c
+++ b/drivers/firewire/fw-sbp2.c
@@ -1099,6 +1099,7 @@ static int add_scsi_devices(struct fw_unit *unit)
 	if (retval < 0) {
 		fw_error("failed to add scsi host\n");
 		scsi_host_put(sd->scsi_host);
+		sd->scsi_host = NULL;
 		return retval;
 	}
 
@@ -1109,6 +1110,7 @@ static int add_scsi_devices(struct fw_unit *unit)
 		fw_error("failed to add scsi device\n");
 		scsi_remove_host(sd->scsi_host);
 		scsi_host_put(sd->scsi_host);
+		sd->scsi_host = NULL;
 		return retval;
 	}
 
-- 
1.4.4.2




