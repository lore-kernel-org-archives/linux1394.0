From: Peter Hurley <peter@hurleysoftware.com>
Subject: [PATCH 2/2] firewire: ohci: Fix config ROM update race
Date: Mon, 10 Mar 2014 20:10:01 -0400
Message-Id: <1394496601-30332-2-git-send-email-peter@hurleysoftware.com>
In-Reply-To: <1394496601-30332-1-git-send-email-peter@hurleysoftware.com>
References: <d2b91d4000e7e3a8d8de01d1fa3e148c@gatzka.org>
	<1394496601-30332-1-git-send-email-peter@hurleysoftware.com>
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 8bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Stefan Richter <stefanr@s5r6.in-berlin.de>
Cc: linux1394-devel@lists.sourceforge.net, Peter Hurley <peter@hurleysoftware.com>

bus_reset_work mistakenly assumes if ohci_set_config_rom() has
setup a next config rom, that the current bus reset reflects those
changes. However, the current bus reset might be unrelated and
the next config ROM address not yet written, in which case the
the atomic config ROM update did not yet happen.

Verify the config ROM address was changed before performing the
remainder of the config ROM fixups. Special case resume from suspend
where the config rom update reuses the old config rom address.

In addition, fix the following confusing sequence where the current
and next config rom addresses are compared and reloaded if equal.

Signed-off-by: Peter Hurley <peter@hurleysoftware.com>
---
 drivers/firewire/ohci.c | 8 +++++---
 1 file changed, 5 insertions(+), 3 deletions(-)

diff --git a/drivers/firewire/ohci.c b/drivers/firewire/ohci.c
index 7afe3df..1bfcb77 100644
--- a/drivers/firewire/ohci.c
+++ b/drivers/firewire/ohci.c
@@ -2032,13 +2032,15 @@ static void bus_reset_work(struct work_struct *work)
 	 * next_config_rom pointer so a new update can take place.
 	 */
 
-	if (ohci->next_config_rom != NULL) {
+	if (ohci->next_config_rom != NULL &&
+	    (ohci->config_rom == ohci->next_config_rom ||
+	     ohci->next_config_rom_bus == reg_read(ohci, OHCI1394_ConfigROMmap))) {
 		if (ohci->next_config_rom != ohci->config_rom) {
 			free_rom      = ohci->config_rom;
 			free_rom_bus  = ohci->config_rom_bus;
+			ohci->config_rom      = ohci->next_config_rom;
+			ohci->config_rom_bus  = ohci->next_config_rom_bus;
 		}
-		ohci->config_rom      = ohci->next_config_rom;
-		ohci->config_rom_bus  = ohci->next_config_rom_bus;
 		ohci->next_config_rom = NULL;
 
 		/*
-- 
1.8.1.2




