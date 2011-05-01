Subject: Re: Bug in recent ohci_set_config_rom implementations
Mime-Version: 1.0 (Apple Message framework v1084)
From: "B.J. Buchalter" <bj@mhlabs.com>
In-Reply-To: <20110501234328.6699f111@stein>
Date: Sun, 1 May 2011 19:26:34 -0400
Message-Id: <4D4C5F77-AF9B-4C35-B2D4-ADB8BED3502F@mhlabs.com>
References: <CD6504A2-9028-40AD-B185-87D1C4974955@mhlabs.com>
	<20110430132424.02166e71@stein>
	<33E4FC45-29B2-448D-ACCB-34EA27EDB36E@mhlabs.com>
	<20110501234328.6699f111@stein>
Content-Type: text/plain; charset="us-ascii"
Content-Transfer-Encoding: quoted-printable
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Stefan Richter <stefanr@s5r6.in-berlin.de>
Cc: linux1394-devel@lists.sourceforge.net

Hi Stefan,

On May 1, 2011, at 5:43 PM, Stefan Richter wrote:

> On May 01 B.J. Buchalter wrote:
>>=20
>> Please let me know what you think...
>=20
> This should look to the OHCI like what my patch from today looks to it.

Sorry; I missed your patch from this morning. I'll take a look at it.

> One thought occurred to me right now.  Consider this sequence:
>=20
>  - we are in bus generation "n",
>    no Config ROM change since last bus reset
>=20
>  - bus reset happens, OHCI continues to use old Config ROM image "A",
>    we are in bus generation "o"
>=20
>  - ohci_set_config_rom is executed, image "B" created
>=20
>  - per ohci_set_config_rom's write to ConfigROMmap,
>    the OHCI takes note to use image "B" in generation "p"
>    but will continue to perform DMA from image "A" during generation "o"
>=20
>  - bus_reset_tasklet is executed, configures BusOptions and ConfigROMmap
>    based on the new image "B",
>    designates buffer of image "A" as free for staging of upcoming ROM
>    updates
>=20
> With my patch, the OHCI will be showing a wild mixture of ROM data from
> version "A", "B", and possibly "C" during generation "o".
>=20
> With your current patch, the same problem occurs, but in addition the
> buffer that held image "A" and is still used for DMA during generation "o"
> is deallocated by bus_reset_tasklet.

I'm not sure I follow how that is the case in my patch. I need to look at=20
yours to see how your analysis applies.

In my patch, given your scenario above, I don't see how generation o is a
problem.=20

Before ohci_set_config_rom is called, OHCI uses the correct image A.

After ohci_set_config_rom is called, OCHI still uses the correct image A,=20
and new image B is designated for generation "p".=20

New bus reset comes in, and OCHI reads B, bus_reset_tasklet swaps to image =
B,
and frees image A. Generation is now p.

The config rom was consistent for generations n, o and p, and there was no=
=20
mixture of A and B during the process.

The above corresponds to the case where there was not a problem before.=20

The case that we are trying to fix is more tricky:

Generation n has ROM A and we call ohci_set_config_rom() twice (or more) in=
 quick succession.

There are three scenarios:

Scenario (1):
Generation n has ROM A
call ohci_set_config_rom() call 1
call ohci_set_config_rom() call 2
-> Scheduled bus_reset fires

Scenario (2):
Generation n has ROM A
call ohci_set_config_rom() call 1
-> external bus-reset fires
call ohci_set_config_rom() call 2
-> Scheduled bus_reset fires

Scenario (3):
Generation n has ROM A
call ohci_set_config_rom() call 1=20
call ohci_set_config_rom() call 2 -> external bus-reset fires during ohci_s=
et_config_rom execution
-> Scheduled bus_reset fires

For Scenario 1, things are simple
	Generation n has ROM A
	ohci_set_config_rom() call 1=20
	  -> creates ROM B DMA
	  -> sets up ohci->next_config_rom=20
	  -> OHCI1394_ConfigROMmap is set with ROM B for generation o
	ohci_set_config_rom() call 2=20
	  -> creates ROM C DMA
	  -> updates ROM B data
	  -> OHCI1394_ConfigROMmap is set with ROM B again for generation o
	  -> deletes ROM C
	-> Scheduled bus_reset fires
	  -> OHCI updates configROMaddr
	  -> OHCI loads OHCI1394_ConfigROMhdr & OHCI1394_BusOptions (but OHCI1394_=
ConfigROMhdr =3D=3D 0, so config rom should be ignored)
	  -> bus_reset_tasklet makes ROM B current
	  -> bus_reset_tasklet patches up OHCI1394_ConfigROMhdr & OHCI1394_BusOpti=
ons
	  -> bus_reset_tasklet frees ROM A
	Generation o has a ROM with OHCI1394_ConfigROMhdr =3D=3D 0 for a short tim=
e and then has ROM B, completely consistent

For Scenario 2, things are simple
	Generation n has ROM A
	ohci_set_config_rom() call 1=20
	  -> creates ROM B DMA
	  -> sets up ohci->next_config_rom=20
	  -> OHCI1394_ConfigROMmap is set with ROM B for generation o
	-> external bus_reset fires
	  -> OHCI updates configROMaddr
	  -> OHCI loads OHCI1394_ConfigROMhdr & OHCI1394_BusOptions (but OHCI1394_=
ConfigROMhdr =3D=3D 0, so config rom should be ignored)
	  -> bus_reset_tasklet makes ROM B current
	  -> bus_reset_tasklet patches up OHCI1394_ConfigROMhdr & OHCI1394_BusOpti=
ons
	  -> bus_reset_tasklet frees ROM A
	ohci_set_config_rom() call 2=20
	  -> creates ROM C DMA
	  -> sets up ohci->next_config_rom=20
	  -> OHCI1394_ConfigROMmap is set with ROM C for generation p
	-> Scheduled bus_reset fires
	  -> OHCI updates configROMaddr
	  -> OHCI loads OHCI1394_ConfigROMhdr & OHCI1394_BusOptions (but OHCI1394_=
ConfigROMhdr =3D=3D 0, so config rom should be ignored)
	  -> bus_reset_tasklet makes ROM C current
	  -> bus_reset_tasklet patches up OHCI1394_ConfigROMhdr & OHCI1394_BusOpti=
ons
	  -> bus_reset_tasklet frees ROM B

	Generation o has a ROM with OHCI1394_ConfigROMhdr =3D=3D 0 for a short tim=
e and then has ROM B, completely consistent
	Generation p has a ROM with OHCI1394_ConfigROMhdr =3D=3D 0 for a short tim=
e and then has ROM C, completely consistent

For Scenario 3, things are less simple, because there are two subcases.
Case A)
	bus_reset_tasklet takes the ohci->lock for the config rom update before oh=
ci_set_config_rom() does

Case B)
	bus_reset_tasklet takes the ohci->lock for the config rom update after ohc=
i_set_config_rom() does

For case A, everything is the same as Scenario 2

Case B is a modification of Scenario 1:
Generation n has ROM A
call ohci_set_config_rom() call 1
call ohci_set_config_rom() call 2
-> external bus_reset fires
-> Scheduled bus_reset fires

	Generation n has ROM A
	ohci_set_config_rom() call 1=20
	  -> creates ROM B DMA
	  -> sets up ohci->next_config_rom=20
	  -> OHCI1394_ConfigROMmap is set with ROM B for generation o
	ohci_set_config_rom() call 2=20
	  -> creates ROM C DMA
	  -> updates ROM B data
	  -> OHCI1394_ConfigROMmap is set with ROM B again for generation o
	  -> deletes ROM C
	-> external bus_reset fires
	  -> OHCI updates configROMaddr
	  -> OHCI loads OHCI1394_ConfigROMhdr & OHCI1394_BusOptions (but OHCI1394_=
ConfigROMhdr =3D=3D 0, so config rom should be ignored)
	  -> bus_reset_tasklet makes ROM B current
	  -> bus_reset_tasklet patches up OHCI1394_ConfigROMhdr & OHCI1394_BusOpti=
ons
	  -> bus_reset_tasklet frees ROM A
	-> Scheduled bus_reset fires

	Generation o has a ROM with OHCI1394_ConfigROMhdr =3D=3D 0 for a short tim=
e and then has ROM B, completely consistent
	Generation p has a ROM ROM B, completely consistent

> Maybe this can be solved by some kind of generation tracking.

I'm pretty sure my approach does not need any tracking; I think it just wor=
ks. Of course it does have the overhead of actually doing the DMA allocatio=
n dynamically; but this is not a hot path -- I'm not sure it is worth worry=
ing about that overhead.

Do you see anything wrong with my analysis? I don't think there is ever any=
 more inconsistency than the original approach ever had.

Best regards,

B.J. Buchalter
Metric Halo=20
http://www.mhlabs.com
=09





