From: =?utf-8?q?Kristian_H=C3=B8gsberg?= <krh@redhat.com>
Subject: [PATCH 8/11] Spell out fw as firewire in sysfs.
Date: Tue,  6 Feb 2007 14:49:37 -0500
Message-Id: <11707913871565-git-send-email-krh@redhat.com>
In-Reply-To: <1170791386847-git-send-email-krh@redhat.com>
References: <1170791380180-git-send-email-krh@redhat.com>
	<11707913851258-git-send-email-krh@redhat.com>
	<11707913862039-git-send-email-krh@redhat.com>
	<11707913862619-git-send-email-krh@redhat.com>
	<1170791386371-git-send-email-krh@redhat.com>
	<1170791386670-git-send-email-krh@redhat.com>
	<1170791386847-git-send-email-krh@redhat.com>
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 8bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Stefan Richter <stefanr@s5r6.in-berlin.de>
Cc: linux1394-devel <linux1394-devel@lists.sourceforge.net>


Signed-off-by: Kristian HÃ¸gsberg <krh@redhat.com>
---
 drivers/firewire/fw-device.c |    2 +-
 1 files changed, 1 insertions(+), 1 deletions(-)

diff --git a/drivers/firewire/fw-device.c b/drivers/firewire/fw-device.c
index 85b6f2c..db7556c 100644
--- a/drivers/firewire/fw-device.c
+++ b/drivers/firewire/fw-device.c
@@ -152,7 +152,7 @@ fw_unit_uevent(struct device *dev, char **envp, int num_envp,
 }
 
 struct bus_type fw_bus_type = {
-	.name = "fw",
+	.name = "firewire",
 	.match = fw_unit_match,
 	.uevent = fw_unit_uevent,
 };
-- 
1.4.4.2




