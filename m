From: Peter Hurley <peter@hurleysoftware.com>
Subject: [PATCH 1/2] firewire: ohci: Fix config ROM overwrite race
Date: Mon, 10 Mar 2014 20:10:00 -0400
Message-Id: <1394496601-30332-1-git-send-email-peter@hurleysoftware.com>
In-Reply-To: <d2b91d4000e7e3a8d8de01d1fa3e148c@gatzka.org>
References: <d2b91d4000e7e3a8d8de01d1fa3e148c@gatzka.org>
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 8bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Stefan Richter <stefanr@s5r6.in-berlin.de>
Cc: linux1394-devel@lists.sourceforge.net, Peter Hurley <peter@hurleysoftware.com>

As documented in ohci_set_config_rom(), the next config ROM header
quadlet in memory must be 0 at bus reset time. However, a race
is possible where a 2nd ohci_set_config_rom() can begin overwriting
the next config ROM image as a bus reset occurs. Since
copy_config_rom() copies the entire ROM including the ROM header
quadlet, a window exists where the next config ROM will appear to
be valid.

Always initialize the config ROM header quadlet to 0 in
copy_config_rom(). Never copy the source config ROM header quadlet;
that should always only be loaded in ohci->next_header.

Reported-by: Stephan Gatzka <stephan.gatzka@gmail.com>
Signed-off-by: Peter Hurley <peter@hurleysoftware.com>
---
 drivers/firewire/ohci.c | 16 ++++++++++------
 1 file changed, 10 insertions(+), 6 deletions(-)

diff --git a/drivers/firewire/ohci.c b/drivers/firewire/ohci.c
index 6f74d8d..7afe3df 100644
--- a/drivers/firewire/ohci.c
+++ b/drivers/firewire/ohci.c
@@ -2198,7 +2198,12 @@ static void copy_config_rom(__be32 *dest, const __be32 *src, size_t length)
 {
 	size_t size = length * 4;
 
-	memcpy(dest, src, size);
+	/* Always initialize the next ROM header to 0 - the config ROM switch
+	 * depends on forcing config ROM unavailable until bus_reset_work can
+	 * manually update the ConfigROMHeader and BusOptions registers
+	 */
+	dest[0] = 0;
+	memcpy(&dest[1], &src[1], size - 4);
 	if (size < CONFIG_ROM_SIZE)
 		memset(&dest[length], 0, CONFIG_ROM_SIZE - size);
 }
@@ -2407,6 +2412,7 @@ static int ohci_enable(struct fw_card *card,
 		if (ohci->next_config_rom == NULL)
 			return -ENOMEM;
 
+		ohci->next_header = config_rom[0];
 		copy_config_rom(ohci->next_config_rom, config_rom, length);
 	} else {
 		/*
@@ -2415,10 +2421,10 @@ static int ohci_enable(struct fw_card *card,
 		 */
 		ohci->next_config_rom = ohci->config_rom;
 		ohci->next_config_rom_bus = ohci->config_rom_bus;
+		ohci->next_header = ohci->next_config_rom[0];
+		ohci->next_config_rom[0] = 0;
 	}
 
-	ohci->next_header = ohci->next_config_rom[0];
-	ohci->next_config_rom[0] = 0;
 	reg_write(ohci, OHCI1394_ConfigROMhdr, 0);
 	reg_write(ohci, OHCI1394_BusOptions,
 		  be32_to_cpu(ohci->next_config_rom[2]));
@@ -2520,10 +2526,8 @@ static int ohci_set_config_rom(struct fw_card *card,
 		next_config_rom = NULL;
 	}
 
-	copy_config_rom(ohci->next_config_rom, config_rom, length);
-
 	ohci->next_header = config_rom[0];
-	ohci->next_config_rom[0] = 0;
+	copy_config_rom(ohci->next_config_rom, config_rom, length);
 
 	reg_write(ohci, OHCI1394_ConfigROMmap, ohci->next_config_rom_bus);
 
-- 
1.8.1.2




