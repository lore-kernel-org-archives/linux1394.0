Message-ID: <1608f4d705041603552d315985@mail.gmail.com>
From: Boris Maryshev <borkee@gmail.com>
Reply-To: Boris Maryshev <borkee@gmail.com>
Subject: Re: eth1394
In-Reply-To: <1113613655.6023.5.camel@mightymouse.home>
Mime-Version: 1.0
References: <1608f4d70504141516f9ab067@mail.gmail.com>
	 <425F7331.6060805@informatik.uni-bremen.de>
	 <1608f4d705041512457e69a9ca@mail.gmail.com>
	 <1113613655.6023.5.camel@mightymouse.home>
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Sat Apr 16 03:56:31 2005
Content-Type: text/plain; charset="ISO-8859-1"
Content-Transfer-Encoding: quoted-printable
Content-Disposition: inline
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Steve Kinneberg <kberg@pobox.com>
Cc: linux1394-devel@lists.sourceforge.net

I see. Thanks for your reply!

Boris

On 4/16/05, Steve Kinneberg <kberg@pobox.com> wrote:
> On Fri, 2005-04-15 at 22:45 +0300, Boris Maryshev wrote:
> > Any plans to fix this?
>=20
> The changes required to fix the 2.4 kernel are too significant for the
> 2.4 1394 driver subsystem.  Development on 2.4 has been in
> small/critical bug fix mode for a long time now and the changes to make
> 2.4 compatible with the rest of the world requires significant changes
> to the core 1394 subsystem.  These major changes have been in the 2.6
> kernel since 2.6.4.
>=20
> >
> > On 4/15/05, Arne Caspari <arnem@informatik.uni-bremen.de> wrote:
> > > Boris Maryshev wrote:
> > > > Hi!
> > > >
> > > > I'm trying to set up ethernet-over-firewire connection between two =
computers.
> > > >
> > > > I have successfully configured interfaces on both machines (eth2,
> > > > 192.168.222.1, Linux 2.4.27 vs. eth1, 192.168.222.2,  Linux 2.6.11;
> > > > MTU is 170 for both) and I'm trying to ping one another.
> > >
> > > Linux 2.4.27 kernels eth1394 is compatible only to linux 2.4 and to
> > > nothing else. Linux 2.6 works fine with other Linux2.6, WinXP and Mac=
OS.
> > >
> > > So you need to upgrade the 2.4 kernel to 2.6
> > >
> > >   /Arne
> > >
> >
> >
> > -------------------------------------------------------
> > SF email is sponsored by - The IT Product Guide
> > Read honest & candid reviews on hundreds of IT Products from real users.
> > Discover which products truly live up to the hype. Start reading now.
> > http://ads.osdn.com/?ad_ide95&alloc_id=14396&op=3Dclick
> > _______________________________________________
> > mailing list linux1394-devel@lists.sourceforge.net
> > https://lists.sourceforge.net/lists/listinfo/linux1394-devel
>=20
>



