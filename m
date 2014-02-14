From: Peter Hurley <peter@hurleysoftware.com>
Subject: [PATCH] firewire: ohci: Fix config ROM overwrite race
Date: Fri, 14 Feb 2014 11:52:25 -0500
Message-Id: <1392396745-4279-1-git-send-email-peter@hurleysoftware.com>
In-Reply-To: <d2b91d4000e7e3a8d8de01d1fa3e148c@gatzka.org>
References: <d2b91d4000e7e3a8d8de01d1fa3e148c@gatzka.org>
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 8bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Stephan Gatzka <stephan.gatzka@gmail.com>
Cc: Stefan Richter <stefanr@s5r6.in-berlin.de>, linux1394-devel@lists.sourceforge.net

Hi Stephan,

On 01/15/2014 06:05 AM, Stephan Gatzka wrote:
> I probably discovered a race condition when setting a new config ROM in
> ohci.c.
>
> Imagine that ohci_set_config_rom() is called and OHCI1394_ConfigROMmap
> is written. Then, a bus reset is scheduled and ohci_set_config_rom()
> exits.
> The bus reset is not done immediately but scheduled after short delay
> (which may be further delayed in br_work()).
>
> Then, a next call to ohci_set_config_rom() is made, probably due to
> loading a driver like firewire_net. This second call reuses the DMA
> buffer of the previous ohci_set_config_rom() call and more or less just
> calls
>
> copy_config_rom(ohci->next_config_rom, config_rom, length);
>
> in line 2523 of ohci.c .
>
> If a bus reset occurs (either our scheduled one or just due to another
> firewire participant) during copy_config_rom() or right after
> copy_config_rom() and _before_
>
> ohci->next_config_rom[0] = 0;
>
> then the registers OHCI1394_BusOptions and OHCI1394_ConfigROMhdr will be
> loaded with the wrong endianess.

ISTM this situation is being caused by the overwrite of the header quadlet
in copy_config_rom().

IOW, when the 2nd ohci_set_config_rom() overwrites the config rom of the
1st ohci_set_config_rom(), it likely starts with the header quadlet.

The sequence would be something like:

CPU 0                                           | CPU 1
                                                |
ohci_set_config_rom  <== 2nd call               |
  spin_lock(ohci->lock)                         |
                                                |
  is ohci->next_config_rom == NULL ?            |
  no -                                          |
  copy_config_rom                               |
    ohci->next_config_rom[0] <= config_rom[0]   |
                                                | <bus reset>
                                                |   <ConfigROMmap <= ConfigROMmap_Next>
                                                |   is first ROM quadlet == 0?
                                                |   no - allow config rom loading/reads
                                                |

> So at least between the bus reset and the end of bus_reset_work() the
> config ROM seem to be in a wrong state.
>
> Unfortunately I've already seen remote accesses to configRom[0] and
> configRom[2] where the endianess of both were wrong. I'm not sure if
> this race condition alone is responsible for that but it might be.

Does the patch below fix your observable error?

Regards,
Peter Hurley

--- %< ---
From: Peter Hurley <peter@hurleysoftware.com>
Date: Fri, 14 Feb 2014 09:06:59 -0500
Subject: [PATCH] firewire: ohci: Fix config ROM overwrite race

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




