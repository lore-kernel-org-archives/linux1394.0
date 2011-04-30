From: "B.J. Buchalter" <bj@mhlabs.com>
Subject: Bug in recent ohci_set_config_rom implementations
Date: Sat, 30 Apr 2011 01:54:52 -0400
Message-Id: <CD6504A2-9028-40AD-B185-87D1C4974955@mhlabs.com>
Mime-Version: 1.0 (Apple Message framework v1084)
Content-Type: text/plain; charset="us-ascii"
Content-Transfer-Encoding: quoted-printable
List-Id: <linux1394-devel.lists.sourceforge.net>
To: linux1394-devel@lists.sourceforge.net

Hey folks,

I think that I have found a bug in the current implementation of ohci_set_c=
onfig_rom().

Older implementations of ohci_set_config_rom() would initiate a bus-reset i=
mmediately using:

		fw_core_initiate_bus_reset(&ohci->card, 1);

The current implementation schedules a deferred bus reset so that multiple =
requests over a short period only cause one reset:

                fw_schedule_bus_reset(&ohci->card, true, true);

The problem is that the code that actually sets up the fields for the bus r=
eset handler checks to see if the fields have already been populated:

2243         if (ohci->next_config_rom =3D=3D NULL) {
2244                 ohci->next_config_rom =3D next_config_rom;
2245                 ohci->next_config_rom_bus =3D next_config_rom_bus;
2246=20
2247                 copy_config_rom(ohci->next_config_rom, config_rom, len=
gth);
2248=20
2249                 ohci->next_header =3D config_rom[0];
2250                 ohci->next_config_rom[0] =3D 0;
2251=20
2252                 reg_write(ohci, OHCI1394_ConfigROMmap,
2253                           ohci->next_config_rom_bus);
2254                 ret =3D 0;
2255         }

So, if user-space adds two or more unit directories in quick succession wha=
t happens is:

	ioctl()
	...
	ohci_set_config_rom()
		-> Schedule Bus Reset
	...
	ioctl()
	ohci_set_config_rom()
	  stale ohci->next_config_rom is set and has not been processed yet, so re=
turn -EBUSY
	Bus reset fires
=09
Result -> Incorrect Config Rom is published (only the first descriptor is i=
ncluded)

The same thing happens if two descriptors are released in quick succession =
(now the only the first descriptor is removed; the rest now appear in the c=
onfig rom).

I have seen this happen with my current userland test code.

Since the "if (ohci->next_config_rom =3D=3D NULL) {" block is run with the =
ochi spinlock held, and the corresponding update code in the bus_reset_task=
let also holds the ochi spinlock we don't have to worry about the Bus Reset=
 update code running while we are updating the data structure. This approac=
h has the benefit of allowing a quick succession of config rom updates to a=
ppear all at once on the FW bus.

Since I am not too familiar with this code, I would like to propose the fol=
lowing fix; if it looks good I will send a patch:

diff --git a/drivers/firewire/ohci.c b/drivers/firewire/ohci.c
index e3c8b60..a027495 100644
--- a/drivers/firewire/ohci.c
+++ b/drivers/firewire/ohci.c
@@ -1973,9 +1973,10 @@ static int ohci_set_config_rom(struct fw_card *card,
 {
        struct fw_ohci *ohci;
        unsigned long flags;
-       int ret =3D -EBUSY;
        __be32 *next_config_rom;
        dma_addr_t uninitialized_var(next_config_rom_bus);
+       __be32 *old_next_config_rom =3D NULL;
+       dma_addr_t uninitialized_var(old_next_config_rom_bus);
=20
        ohci =3D fw_ohci(card);
=20
@@ -2014,22 +2015,39 @@ static int ohci_set_config_rom(struct fw_card *card,
=20
        spin_lock_irqsave(&ohci->lock, flags);
=20
-       if (ohci->next_config_rom =3D=3D NULL) {
-               ohci->next_config_rom =3D next_config_rom;
-               ohci->next_config_rom_bus =3D next_config_rom_bus;
-
-               copy_config_rom(ohci->next_config_rom, config_rom, length);
+       /* If there is an already pending config_rom update,=20
+        * grab the memory and dma addresses so that we can free
+        * them, and then replace the pending info with the=20
+        * new config_rom info
+        */
+=20=20=20=20=20=20=20=20
+       if (ohci->next_config_rom !=3D NULL) {
+               old_next_config_rom =3D ohci->next_config_rom;
+               old_next_config_rom_bus =3D ohci->next_config_rom_bus;
+       }
+=20=20=20=20=20=20=20
+       ohci->next_config_rom =3D next_config_rom;
+       ohci->next_config_rom_bus =3D next_config_rom_bus;
=20
-               ohci->next_header =3D config_rom[0];
-               ohci->next_config_rom[0] =3D 0;
+       copy_config_rom(ohci->next_config_rom, config_rom, length);
=20
-               reg_write(ohci, OHCI1394_ConfigROMmap,
-                         ohci->next_config_rom_bus);
-               ret =3D 0;
-       }
+       ohci->next_header =3D config_rom[0];
+       ohci->next_config_rom[0] =3D 0;
=20
+       reg_write(ohci, OHCI1394_ConfigROMmap,
+                 ohci->next_config_rom_bus);
+=20=20=20=20=20=20=20
        spin_unlock_irqrestore(&ohci->lock, flags);
=20
+=20=20=20=20=20=20=20=20
+       /* If there was pending config_rom update info free
+        * the dma info.
+        */
+=20=20=20=20=20=20=20=20
+       if (old_next_config_rom !=3D NULL)=20=20
+               dma_free_coherent(ohci->card.device, CONFIG_ROM_SIZE,
+                                 old_next_config_rom, old_next_config_rom_=
bus);
+=20=20=20=20=20=20=20
        /*
         * Now initiate a bus reset to have the changes take
         * effect. We clean up the old config rom memory and DMA
@@ -2037,13 +2055,10 @@ static int ohci_set_config_rom(struct fw_card *card,
         * controller could need to access it before the bus reset
         * takes effect.
         */
-       if (ret =3D=3D 0)
-               fw_schedule_bus_reset(&ohci->card, true, true);
-       else
-               dma_free_coherent(ohci->card.device, CONFIG_ROM_SIZE,
-                                 next_config_rom, next_config_rom_bus);
=20
-       return ret;
+       fw_schedule_bus_reset(&ohci->card, true, true);
+
+       return 0;
 }

Best regards,

B.J. Buchalter
Metric Halo=20
http://www.mhlabs.com
=09





