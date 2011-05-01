Subject: Re: Bug in recent ohci_set_config_rom implementations
Mime-Version: 1.0 (Apple Message framework v1084)
From: B.J. Buchalter <bj@mhlabs.com>
In-Reply-To: <20110430132424.02166e71@stein>
Date: Sun, 1 May 2011 16:24:46 -0400
Message-Id: <33E4FC45-29B2-448D-ACCB-34EA27EDB36E@mhlabs.com>
References: <CD6504A2-9028-40AD-B185-87D1C4974955@mhlabs.com>
	<20110430132424.02166e71@stein>
Content-Type: text/plain; charset="us-ascii"
Content-Transfer-Encoding: quoted-printable
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Stefan Richter <stefanr@s5r6.in-berlin.de>
Cc: linux1394-devel@lists.sourceforge.net


On Apr 30, 2011, at 7:24 AM, Stefan Richter wrote:

> Alas this is not save at this point.
>=20
> While you can keep any races between CPUs in check by card->lock, you
> still have to watch out for races between CPU and OHCI device.
>=20
> As soon as you wrote the memory buffer address into OHCI1394_ConfigROMmap,
> you need to work with the assumption that the OHCI is reading in that
> area from now on, since a bus reset could happen any time.
>=20
> Which means that bus_reset_tasklet is the only point (besides pci_remove)
> at which a buffer that was announced by reg_write(ohci,
> OHCI1394_ConfigROMmap, ...) can be deallocated.

I was afraid of that -- just was not sure about the HW requirements. I need=
 more time to
digest what you have written about the 2 buffer solution. I am a bit concer=
ned that you=20
might need 3 buffers.=20

I have thought about what you wrote, and I think that the following may wor=
k:

In ohci_set_config_rom,

 Unconditionally allocate a new DMA block.
 Under the lock,=20
  If ohci->next_config_rom is NULL, then there is no pending config rom upd=
ate
    So, use the new DMA block as before, and set local next_config_rom to N=
ULL, so that we won't delete the dma buffer=20
  else if ohci->next_config_rom !=3D NULL, then there is a pending config r=
om update
    -> this means that the bus_reset_tasklet has not yet consumed the pendi=
ng cr buffer
    -> since the bus_reset_tasklet will actually set the two OHCI internal =
registers, this means that either the ochi has not dma'ed the buffer, or th=
e config rom=20=20=20=20
       header is still 0
    -> under the lock, we can still update the data in the pending cr dma b=
uffer, and the ohci->next_header
    -> but we need to delete the unused allocated dma buffer, so leave the =
local next_config_rom alone
 after releasing the lock, if next_config_rom !=3D NULL, call dma_free_cohe=
rent(...)

I think this fixes the issues with releasing the DMA buffer and I am 99% th=
at this will either update the pending buffer before the HW registers are u=
pdated, or will post a new pending buffer if the HW registers have already =
been updated.

This works on my box, but I have not tested against a bus reset coming in b=
etween the first posting and the expected bus reset occurring.

Please let me know what you think...


Here is a diff from the unmodified sources:

diff --git a/drivers/firewire/ohci.c b/drivers/firewire/ohci.c
index e3c8b60..79615a0 100644
--- a/drivers/firewire/ohci.c
+++ b/drivers/firewire/ohci.c
@@ -1973,8 +1973,7 @@ static int ohci_set_config_rom(struct fw_card *card,
 {
        struct fw_ohci *ohci;
        unsigned long flags;
-       int ret =3D -EBUSY;
-       __be32 *next_config_rom;
+       __be32 *next_config_rom =3D NULL;
        dma_addr_t uninitialized_var(next_config_rom_bus);
=20
        ohci =3D fw_ohci(card);
@@ -2014,22 +2013,40 @@ static int ohci_set_config_rom(struct fw_card *card,
=20
        spin_lock_irqsave(&ohci->lock, flags);
=20
+       /* If there is not an already pending config_rom update,=20
+     * push our new allocation into the ohci->next_config_rom
+        * and then mark the local variable as null so that we=20
+        * won't deallocate the new buffer.
+        *
+        * OTOH, if there is a pending config_rom update, just
+        * use that buffer with the new config_rom data, and=20
+        * let this routine free the unused DMA allocation
+        */
+=20=20=20=20=20=20=20=20
        if (ohci->next_config_rom =3D=3D NULL) {
                ohci->next_config_rom =3D next_config_rom;
-               ohci->next_config_rom_bus =3D next_config_rom_bus;
-
-               copy_config_rom(ohci->next_config_rom, config_rom, length);
-
-               ohci->next_header =3D config_rom[0];
-               ohci->next_config_rom[0] =3D 0;
-
-               reg_write(ohci, OHCI1394_ConfigROMmap,
-                         ohci->next_config_rom_bus);
-               ret =3D 0;
+               ohci->next_config_rom_bus =3D next_config_rom_bus;=20
+               next_config_rom =3D NULL;
        }
+=20=20=20=20=20=20=20
+       copy_config_rom(ohci->next_config_rom, config_rom, length);
+
+       ohci->next_header =3D config_rom[0];
+       ohci->next_config_rom[0] =3D 0;
=20
+       reg_write(ohci, OHCI1394_ConfigROMmap,
+                 ohci->next_config_rom_bus);
+=20=20=20=20=20=20=20
        spin_unlock_irqrestore(&ohci->lock, flags);
=20
+=20=20=20=20=20=20=20=20
+       /* If we didn't use the DMA allocation, delete it.
+        */
+=20=20=20=20=20=20=20=20
+       if (next_config_rom !=3D NULL)=20=20
+               dma_free_coherent(ohci->card.device, CONFIG_ROM_SIZE,
+                                 next_config_rom, next_config_rom_bus);
+=20=20=20=20=20=20=20
        /*
         * Now initiate a bus reset to have the changes take
         * effect. We clean up the old config rom memory and DMA
@@ -2037,13 +2054,10 @@ static int ohci_set_config_rom(struct fw_card *card,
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
=20


B.J. Buchalter
Metric Halo=20
http://www.mhlabs.com
=09





