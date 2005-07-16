Message-ID: <42D94DAB.2050302@s5r6.in-berlin.de>
From: Stefan Richter <stefanr@s5r6.in-berlin.de>
MIME-Version: 1.0
Subject: Re: changes to ieee1394/sbp2 outside of linux1394.org
References: <1120926901.5008.12.camel@mulgrave> <200507091656.j69GuP5Y028863@einhorn.in-berlin.de> <20050715005309.GB14816@ime.usp.br> <20050715014312.GI13229@phunnypharm.org> <20050715155332.GA3954@ime.usp.br> <20050715172854.GJ13229@phunnypharm.org> <20050715185034.GA3903@ime.usp.br> <20050715205741.GN13229@phunnypharm.org> <20050716014225.GA9733@ime.usp.br> <20050716155637.GA22044@phunnypharm.org> <20050716164202.GA3846@ime.usp.br>
In-Reply-To: <20050716164202.GA3846@ime.usp.br>
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Sat Jul 16 11:13:47 2005
Content-Type: text/plain; charset="ISO-8859-1"; format=flowed
Content-Transfer-Encoding: quoted-printable
List-Id: <linux1394-devel.lists.sourceforge.net>
To: linux-scsi@vger.kernel.org, linux1394-devel@lists.sourceforge.net
Cc: =?ISO-8859-1?Q?Rog=E9rio_Brito?= <rbrito@ime.usp.br>

Rog=E9rio Brito wrote:
> I just modprobe'd sd_mod by hand and the device was recognized:
[...]
> ieee1394: sbp2: Logged into SBP-2 device
> ieee1394: Node 0-00:1023: Max speed [S400] - Max payload [2048]
>   Vendor: ST316002  Model: 1A                Rev: 3.06
>   Type:   Unknown                            ANSI SCSI revision: 06
> SCSI device sda: 312581808 512-byte hdwr sectors (160042 MB)
[...]
> I had to load sd_mod by hand, though. The hotplug scripts didn't load it
> this time.

The .../device/type is 14, right?

In the scsi.agent patch I posted earlier I added that device number and its
association with sd_mod. However I must admit I did not test this patch in
the form that I posted since my distro uses a little different scsi.agent.

I could check your scsi.agent if you upload or post it although the necessa=
ry
addition is trivial.

But make sure hotplug is really active and not accidently disabled.
(E.g. sbp2 should be autoloaded too when ieee1394 detected an SBP-2 device.)
--=20
Stefan Richter
-=3D=3D=3D=3D=3D-=3D-=3D-=3D -=3D=3D=3D =3D----
http://arcgraph.de/sr/



