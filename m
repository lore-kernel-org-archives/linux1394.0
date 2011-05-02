From: "B.J. Buchalter" <bj@mhlabs.com>
Subject: [PATCH] Fix for broken configrom updates in quick succession
Date: Mon, 2 May 2011 13:33:42 -0400
Message-Id: <185B5CA1-FFD3-4008-B61D-1EC9C4796C5E@mhlabs.com>
Mime-Version: 1.0 (Apple Message framework v1084)
Content-Type: text/plain; charset="us-ascii"
Content-Transfer-Encoding: quoted-printable
List-Id: <linux1394-devel.lists.sourceforge.net>
To: linux1394-devel@lists.sourceforge.net

Current implementation of ohci_set_config_rom() uses a deferred
bus reset via fw_schedule_bus_reset(). If clients add multiple
unit descriptors to the config_rom in quick succession, the
deferred bus reset may not have fired before succeeding update
requests have come in. This can lead to an incorrect partial
update of the config_rom for both addition and removal of
config_rom descriptors, as the ohci_set_config_rom() routine
will return -EBUSY if a previous pending update has not been
completed yet; the requested update just gets dropped on the floor.

This patch recognizes that the "in-flight" update can be modified
until it has been processed by the bus-reset, and the locking
in the bus_reset_tasklet ensures that the update is done atomically
with respect to modifications made by ohci_set_config_rom(). The
-EBUSY error case is simply removed.

Signed-off-by: Benjamin Buchalter <bj@mhlabs.com>
---
 drivers/firewire/ohci.c |   50 ++++++++++++++++++++++++++++++-------------=
---
 1 files changed, 32 insertions(+), 18 deletions(-)

diff --git a/drivers/firewire/ohci.c b/drivers/firewire/ohci.c
index e3c8b60..79615a0 100644
--- a/drivers/firewire/ohci.c
+++ b/drivers/firewire/ohci.c
@@ -1973,8 +1973,7 @@ static int ohci_set_config_rom(struct fw_card *card,
 {
 	struct fw_ohci *ohci;
 	unsigned long flags;
-	int ret =3D -EBUSY;
-	__be32 *next_config_rom;
+	__be32 *next_config_rom =3D NULL;
 	dma_addr_t uninitialized_var(next_config_rom_bus);
=20
 	ohci =3D fw_ohci(card);
@@ -2014,22 +2013,40 @@ static int ohci_set_config_rom(struct fw_card *card,
=20
 	spin_lock_irqsave(&ohci->lock, flags);
=20
+	/* If there is not an already pending config_rom update,=20
+        * push our new allocation into the ohci->next_config_rom
+	 * and then mark the local variable as null so that we=20
+	 * won't deallocate the new buffer.
+	 *
+	 * OTOH, if there is a pending config_rom update, just
+	 * use that buffer with the new config_rom data, and=20
+	 * let this routine free the unused DMA allocation
+	 */
+=09=20
 	if (ohci->next_config_rom =3D=3D NULL) {
 		ohci->next_config_rom =3D next_config_rom;
-		ohci->next_config_rom_bus =3D next_config_rom_bus;
-
-		copy_config_rom(ohci->next_config_rom, config_rom, length);
-
-		ohci->next_header =3D config_rom[0];
-		ohci->next_config_rom[0] =3D 0;
-
-		reg_write(ohci, OHCI1394_ConfigROMmap,
-			  ohci->next_config_rom_bus);
-		ret =3D 0;
+		ohci->next_config_rom_bus =3D next_config_rom_bus;=20
+		next_config_rom =3D NULL;
 	}
+=09
+	copy_config_rom(ohci->next_config_rom, config_rom, length);
+
+	ohci->next_header =3D config_rom[0];
+	ohci->next_config_rom[0] =3D 0;
=20
+	reg_write(ohci, OHCI1394_ConfigROMmap,
+		  ohci->next_config_rom_bus);
+=09
 	spin_unlock_irqrestore(&ohci->lock, flags);
=20
+=09=20
+	/* If we didn't use the DMA allocation, delete it.
+	 */
+=09=20
+	if (next_config_rom !=3D NULL)=20=20
+		dma_free_coherent(ohci->card.device, CONFIG_ROM_SIZE,
+				  next_config_rom, next_config_rom_bus);
+=09
 	/*
 	 * Now initiate a bus reset to have the changes take
 	 * effect. We clean up the old config rom memory and DMA
@@ -2037,13 +2054,10 @@ static int ohci_set_config_rom(struct fw_card *card,
 	 * controller could need to access it before the bus reset
 	 * takes effect.
 	 */
-	if (ret =3D=3D 0)
-		fw_schedule_bus_reset(&ohci->card, true, true);
-	else
-		dma_free_coherent(ohci->card.device, CONFIG_ROM_SIZE,
-				  next_config_rom, next_config_rom_bus);
=20
-	return ret;
+	fw_schedule_bus_reset(&ohci->card, true, true);
+
+	return 0;
 }
=20
 static void ohci_send_request(struct fw_card *card, struct fw_packet *pack=
et)
--=20
1.7.0.4




