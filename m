Message-ID: <42D82E49.7090907@s5r6.in-berlin.de>
From: Stefan Richter <stefanr@s5r6.in-berlin.de>
MIME-Version: 1.0
Subject: Re: changes to ieee1394/sbp2 outside of linux1394.org
References: <1120926901.5008.12.camel@mulgrave> <200507091656.j69GuP5Y028863@einhorn.in-berlin.de> <20050715005309.GB14816@ime.usp.br> <20050715014312.GI13229@phunnypharm.org> <20050715155332.GA3954@ime.usp.br> <20050715172854.GJ13229@phunnypharm.org> <20050715185034.GA3903@ime.usp.br> <20050715205741.GN13229@phunnypharm.org>
In-Reply-To: <20050715205741.GN13229@phunnypharm.org>
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Fri Jul 15 14:48:05 2005
Content-Type: text/plain; charset="ISO-8859-1"; format=flowed
Content-Transfer-Encoding: quoted-printable
List-Id: <linux1394-devel.lists.sourceforge.net>
To: =?ISO-8859-1?Q?Rog=E9rio_Brito?= <rbrito@ime.usp.br>
Cc: Ben Collins <bcollins@debian.org>, linux-scsi@vger.kernel.org, linux1394-devel@lists.sourceforge.net, James.Bottomley@SteelEye.com

Ben Collins wrote:
> On Fri, Jul 15, 2005 at 03:50:34PM -0300, Rog=E9rio Brito wrote:
>>I already tried this and things stopped working. :-( I put the dmesg log =
on
>><http://www.ime.usp.br/~rbrito/bug/> anyway.
>=20
> No, there are changes in the current rev of the repo. Are sure you tried
> the latest rev?

(The latest rev from linux1394.org includes the changed TYPE_RBC handling,
i.e. has it moved out of sbp2 into the scsi drivers, plus some further
cleanups. I.e. it is close to the code which caused Rog=E9rio's first failu=
re
report at linux-kernel about the -mm tree.)

>>Any other things that I should try? Any printk's that I can add to help
>>debug this thing?

Rog=E9rio, try "modprobe ieee1394 disable_irm=3D1" again, of course before
ohci1394 is loaded. Make sure that sd_mod was loaded.

If this does not help, enable scsi_print_command(...) and scsi_print_sense(=
...)
in sbp2scsi_complete_command(), i.e. #define CONFIG_IEEE1394_SBP2_DEBUG 1
or 2 near the beginning of sbp2.c. I assume there won't be too much resulti=
ng
SCSI traffic logged, so you could post it directly here to the lists.

Thanks,
--=20
Stefan Richter
-=3D=3D=3D=3D=3D-=3D-=3D-=3D -=3D=3D=3D -=3D=3D=3D=3D
http://arcgraph.de/sr/



