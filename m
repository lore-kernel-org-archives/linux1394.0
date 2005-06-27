From: Andrew Morton <akpm@osdl.org>
Subject: Re: Problems with Firewire and -mm kernels (was: Re: 2.6.12-mm2)
Message-Id: <20050627164540.7ded07fc.akpm@osdl.org>
In-Reply-To: <20050627025059.GC10920@ime.usp.br>
References: <20050626040329.3849cf68.akpm@osdl.org>
	<42BE99C3.9080307@trex.wsi.edu.pl>
	<20050627025059.GC10920@ime.usp.br>
Mime-Version: 1.0
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Mon Jun 27 16:45:07 2005
Content-Type: text/plain; charset="ISO-8859-1"
Content-Transfer-Encoding: quoted-printable
List-Id: <linux1394-devel.lists.sourceforge.net>
To: =?ISO-8859-1?Q?Rog=E9rio?= Brito <rbrito@ime.usp.br>
Cc: linux-kernel@vger.kernel.org, linux1394-devel@lists.sourceforge.net

(Added linux1394-devel)

Rog=E9rio Brito <rbrito@ime.usp.br> wrote:
>
> Hi, Andrew.
>=20
> I am experiencing problems with -mm kernels and my firewire HD. I can use
> it without any problems with Linus's 2.6.12, but I had problems with both
> -mm1 and -mm2 (I just compiled -mm2 to see if the problem would go away,
> but it didn't).
>=20
> I am using the same .config file for all compiles, except that I wanted to
> use the -mm tree for some things that I think would be orthogonal to the
> issue (like using FUSE, for example).
>=20
> I can't provide more details now, but as soon as I go to work with the
> machine that presented the problem, I can give you all the details.
>=20
> Essentially, what happens with -mm kernels that don't happen with Linus's
> kernel is that the sbp2 module gets loaded, but it seems that the subsyst=
em
> never gets to actually see the partitions of the HD (I am using a HFS+
> formatted disk for transfers of data between Linux and MacOS X).
>=20
> If others also have the problem, I would like to know about it.
>=20
> The Firewire controller that I am using is a vanilla VIA card and the HD =
is
> a Seagate PATA HD in a Firewire enclosure (it's a ADS Tech DLX-185, if I =
am
> not mistaken).
>=20
> As I said, I can provide further details if wanted/needed.
>=20
>=20

Could you please generate the dmesg output from 2.6.12 and 2.6.12-mm2 and,
if there are any relevant-looking differences, send them?

Also, try:

wget ftp://ftp.kernel.org/pub/linux/kernel/people/akpm/patches/2.6/2.6.12/2=
.6.12-mm2/broken-out/gregkh-pci-pci-collect-host-bridge-resources-02.patch

patch -R -p1 < gregkh-pci-pci-collect-host-bridge-resources-02.patch

Thanks.



