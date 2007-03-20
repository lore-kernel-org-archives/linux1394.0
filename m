Subject: Patch: fw-device.h juju stack.
From: Marc Butler <marcbutler@fastmail.com.au>
Content-Type: multipart/mixed; boundary="=-jD253kSP5MrH3/BFlefV"
Date: Tue, 20 Mar 2007 14:23:35 -0600
Message-Id: <1174422215.7147.7.camel@wombat>
Mime-Version: 1.0
Reply-To: marcbutler@fastmail.com.au
List-Id: <linux1394-devel.lists.sourceforge.net>
To: linux1394-devel@lists.sourceforge.net

--=-jD253kSP5MrH3/BFlefV
Content-Type: text/plain
Content-Transfer-Encoding: 7bit

Hi Kristian + list,

Adds constants for phy registers. (FIXME: fw-card.c:398)
I have tried to be careful: but it is of course prudent to double-check
the constants.

I thought fw-device.h looked like the most appropriate home.

Marc

--=-jD253kSP5MrH3/BFlefV
Content-Disposition: attachment; filename=fw-device.h.diff
Content-Type: text/x-patch; name=fw-device.h.diff; charset=UTF-8
Content-Transfer-Encoding: 7bit

diff --git a/drivers/firewire/fw-device.h b/drivers/firewire/fw-device.h
index ba0e246..1bc84e4 100644
--- a/drivers/firewire/fw-device.h
+++ b/drivers/firewire/fw-device.h
@@ -95,6 +95,43 @@ #define CSR_DEPENDENT_INFO	0x14
 #define CSR_MODEL		0x17
 #define CSR_INSTANCE		0x18
 
+/* Bit fields _within_ the PHY registers. */
+#define PHY_PHYSICAL_ID		0xFC
+#define PHY_ROOT		0x02
+#define PHY_POWER_STATUS	0x01
+#define PHY_ROOT_HOLD_OFF	0x80
+#define PHY_BUS_RESET		0x40
+#define PHY_GAP_COUNT		0x3F
+#define PHY_EXTENDED		0xE0
+#define PHY_TOTAL_PORTS		0x0F
+#define PHY_MAX_SPEED		0xE0
+#define PHY_REPEATER_DELAY	0x0F
+#define PHY_LINK_ACTIVE		0x80
+#define PHY_CONTENDER		0x40
+#define PHY_REPEATER_JITTER	0x38
+#define PHY_POWER_CLASS		0x07
+#define PHY_RESUME_INTR		0x80
+#define PHY_SHORT_BUS_RESET	0x40
+#define PHY_LOOP_DETECTED	0x20
+#define PHY_POWER_FAILURE	0x10
+#define PHY_TIME_OUT		0x08
+#define PHY_PORT_EVENT		0x04
+#define PHY_ENABLE_ACCEL	0x02
+#define PHY_ENABLE_MULTI	0x01
+#define PHY_PAGE_SELECT		0xE0
+#define PHY_PORT_SELECT		0x0F
+
+/* Bit fields _within_ the PHY port status page. */
+#define PHY_PORT_ASTAT		0xC0
+#define PHY_PORT_BSTAT		0x30
+#define PHY_PORT_CHILD		0x08
+#define PHY_PORT_CONNECTED	0x04
+#define PHY_PORT_BIAS		0x02
+#define PHY_PORT_DISABLED	0x01
+#define PHY_PORT_SPEED		0xE0
+#define PHY_PORT_INTR_ENABLE	0x10
+#define PHY_PORT_FAULT		0x08
+
 #define SBP2_COMMAND_SET_SPECIFIER	0x38
 #define SBP2_COMMAND_SET		0x39
 #define SBP2_COMMAND_SET_REVISION	0x3b

--=-jD253kSP5MrH3/BFlefV--




