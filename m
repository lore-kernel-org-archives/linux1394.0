From: "Jason Pyeron" <jpyeron@pdinc.us>
References: <20090804155426.GV10404@ltw.loris.tv><20090804163626.20105.qmail@stuge.se><4A788798.5050507@s5r6.in-berlin.de>
	<27dd34e60908041457j5fea12b0odfa81222aa72aad2@mail.gmail.com>
Subject: RE: linux1394.org
Date: Tue, 4 Aug 2009 18:13:07 -0400
Message-ID: <53B4F69BFD1A497AB215A18C4B762C24@phoenix>
MIME-Version: 1.0
In-Reply-To: <27dd34e60908041457j5fea12b0odfa81222aa72aad2@mail.gmail.com>
Content-Type: text/plain; charset="iso-8859-1"
Content-Transfer-Encoding: quoted-printable
List-Id: <linux1394-devel.lists.sourceforge.net>
To: 'Dan Dennedy' <dan@dennedy.org>, 'Stefan Richter' <stefanr@s5r6.in-berlin.de>
Cc: linux1394-devel@lists.sourceforge.net, 'Peter Stuge' <peter@stuge.se>, 'Ben Collins' <ben.collins@ubuntu.com>

=20

> -----Original Message-----
> From: Dan Dennedy [mailto:dan@dennedy.org]=20
> Sent: Tuesday, August 04, 2009 17:57
> To: Stefan Richter
> Cc: linux1394-devel@lists.sourceforge.net; Peter Stuge; Ben Collins
> Subject: Re: linux1394.org
>=20
> The Subversion repo is not that critical to me as the libraw1394 and
> libiec61883 maintainer. I have a git repo of libraw1394=20
> already on dennedy.org. I can push libiec61883 to there as=20
> well (minus the svn history for now :-( ), and then make sure=20
> the wiki has the git pull info as well as gitweb links  And=20
> then, I can setup a push to kernel.org as well. I am out of=20
> town for the next couple of days, but I can do some things=20
> remotely. Other things can wait for my return.
>=20
> Can the tarballs be attached to the wiki? There is also still a
> libraw1394 project at SourceForge to which I can upload the=20
> tarballs for hosting downloads.
>=20
> On Tue, Aug 4, 2009 at 12:10 PM, Stefan
> Richter<stefanr@s5r6.in-berlin.de> wrote:
> > Peter Stuge wrote:



Last time this happened we offered to provide domain and ns services for the
project, offer still stands.

Don=92t know if we want to handle file hosting though.



> >>
> >> Hi Adrian,
> >>
> >> Adrian Knoth wrote:
> >>>
> >>> No nameservers for linux1394.org.
> >>
> >> I'm so spoilt by dnsqr output. :p
> >>
> >>
> >>> whois:
> >>>
> >>> Domain Name:LINUX1394.ORG
> >>> Created On:30-Jul-2002 17:14:30 UTC
> >>> Last Updated On:01-Aug-2009 10:07:18 UTC Expiration=20
> Date:30-Jul-2010=20
> >>> 17:14:30 UTC
> >>
> >> ..
> >>>
> >>> Name Server:NS1.PHUNNYPHARM.ORG
> >>> Name Server:NS.SWISSDISK.COM
> >>
> >> Affilias has a really good system with instant-on for new=20
> domain name=20
> >> registrations. It is quite possible that they are equally quick to=20
> >> respond to expired domain names.
> >>
> >> Looking at the last updated and expiration date, it is concievable=20
> >> that the domain name actually was deactiveated on July 30,=20
> and then=20
> >> renewed on August 1.
> >>
> >> Maybe the name servers just aren't back in the org. zone=20
> yet. I would=20
> >> give it another day or two.
> >
> > <ben.collins@ubuntu.com> might work for the moment. =A0(Cc'd)
> >
> > Ben, is this just a glitch, or should somebody of the=20
> currently active
> > linux1394 people lend a hand in some way?
> >
> >>> Unfortunately, all the links to libiec61883 in the=20
> 1394wiki point to=20
> >>> linux1394.org.
> >>>
> >>> I was looking for the latest upstream version, though I=20
> still don't=20
> >>> know if there's libiec61883-1.3 and where to get it, except from
> >>> svn.linux1394.org)
> >
> > Was it actually in SVN? =A0I think there were just tarball releases.
> > Anyway, Dan has the master copy. :-) =A0I have got the following:
> > $ md5sum lib{iec61883,raw1394}-*.tar.gz=20
> > 7f531c1599bfe8f385a2cb4e56e9d93b =A0libiec61883-1.0.0.tar.gz
> > 08f46840912ae2032499186228842a32 =A0libiec61883-1.1.0.tar.gz
> > 8af39fff74988073c3ad53fbab147da9 =A0libiec61883-1.2.0.tar.gz=20
> > bd0b262d017631c171385db64b6e659d =A0libraw1394-1.1.0.tar.gz
> > eea394f74afecd6a22f74110128c9fb6 =A0libraw1394-1.2.0.tar.gz=20
> > e6210ff05b7f4ec0401ad3d11f493e1a =A0libraw1394-1.2.1.tar.gz=20
> > c5d9ab62bd25dba96af010b3471e816a =A0libraw1394-1.3.0.tar.gz
> > f037629cc02509d4f24f6170bd656694 =A0libraw1394-2.0.0.tar.gz
> > 250313444b0ddfad6d82db237ee71c32 =A0libraw1394-2.0.3.tar.gz
> > 38d6dad9c90dcb776574af0ee93bda33 =A0libraw1394-2.0.4.tar.gz
> >
> >> This is of course bad. Does anyone know the IP of the different=20
> >> names, so that people who want to can add them to their hosts file=20
> >> while the DNS issue is figured out?
> >>
> >>
> >> //Peter
> >
> > --
> > Stefan Richter
> > -=3D=3D=3D=3D=3D-=3D=3D--=3D =3D--- --=3D--
> > http://arcgraph.de/sr/
> >
>=20
>=20
>=20
> --=20
> +-DRD-+
>=20
> --------------------------------------------------------------
> ----------------
> Let Crystal Reports handle the reporting - Free Crystal=20
> Reports 2008 30-Day trial. Simplify your report design,=20
> integration and deployment - and focus on what you do best,=20
> core application coding. Discover what's new with Crystal=20
> Reports now.  http://p.sf.net/sfu/bobj-july=20
> _______________________________________________
> mailing list linux1394-devel@lists.sourceforge.net
> https://lists.sourceforge.net/lists/listinfo/linux1394-devel
>=20




--
-=3D-=3D-=3D-=3D-=3D-=3D-=3D-=3D-=3D-=3D-=3D-=3D-=3D-=3D-=3D-=3D-=3D-=3D-=
=3D-=3D-=3D-=3D-=3D-=3D-=3D-=3D-=3D-=3D-=3D-=3D-=3D-=3D-
-                                                               -
- Jason Pyeron                      PD Inc. http://www.pdinc.us -
- Principal Consultant              10 West 24th Street #100    -
- +1 (443) 269-1555 x333            Baltimore, Maryland 21218   -
-                                                               -
-=3D-=3D-=3D-=3D-=3D-=3D-=3D-=3D-=3D-=3D-=3D-=3D-=3D-=3D-=3D-=3D-=3D-=3D-=
=3D-=3D-=3D-=3D-=3D-=3D-=3D-=3D-=3D-=3D-=3D-=3D-=3D-=3D-
This message is copyright PD Inc, subject to license 20080407P00.




