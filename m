Date: Sat, 12 Jan 2013 09:27:30 +0100
From: Stefan Richter <stefanr@s5r6.in-berlin.de>
Subject: Re: IPv6 over firewire
Message-ID: <20130112092730.2cd18294@stein>
In-Reply-To: <50F10C53.4000803@gmail.com>
References: <50EF1AEB.1080704@gmail.com> <50EFE095.2040505@linux-ipv6.org>
	<50F10C53.4000803@gmail.com>
Mime-Version: 1.0
Content-Type: text/plain; charset="US-ASCII"
Content-Transfer-Encoding: quoted-printable
List-Id: <linux1394-devel.lists.sourceforge.net>
To: stephan.gatzka@gmail.com
Cc: YOSHIFUJI Hideaki <yoshfuji@linux-ipv6.org>, netdev@vger.kernel.org, linux1394-devel@lists.sourceforge.net

On Jan 12 Stephan Gatzka wrote:
>=20
> > And, last but big issue is, well, packet inspection at
> > driver level.  For example, you use ndisc_parse_options()
> > and code depends on CONFIG_IPV6=3Dy.
>=20
> Good point. Of course I can make firewire-net dependent from IPv6.
>=20
> The other option is to build a separate firewire_ipv6 module.=20
> Implementing that looks easy enough. From the original firewire net=20
> driver I just need a hook to register a function that investigates=20
> incoming packets for IPv6 link layer option. In addition,=20
> fwnet_peer_find_by_guid must be exported.
>=20
> Stefan, what is your opinion on that?

>From your previous patch it looks like that the RFC 3146 related parts in
drivers/firewire/net.c are just a few places that can be enclosed into
#if/#endif blocks.  That way, firewire-net will be built according to the
same Kconfig switches as before, and gets RFC 3146 capability if
CONFIG_IPV6=3Dy or =3Dm.

#if/#endif are generally not very nice, but in this case I think they can
be kept localized and thus are more beneficial than hurtful.

There is a catch:  Since both net/ipv6/Kconfig::IPV6 and
drivers/firewire/Kconfig::FIREWIRE_NET are tristate variables, we need to
prevent CONFIG_FIREWIRE_NET=3Dy while CONFIG_IPV6=3Dm.  One way to do that
would be like it was done for the infrared remote control support in the
firedtv driver which depends on the CONFIG_INPUT tristate variable.  This
was solved like this:
  - The helper variable drivers/media/firewire/Kconfig::DVB_FIREDTV_INPUT
    was added.
  - This variable is true if CONFIG_INPUT=3Dy,
    or if CONFIG_DVB_FIREDTV=3Dm and CONFIG_INPUT=3Dm.
    In other words, if CONFIG_INPUT=3Dm and CONFIG_DVB_FIREDTV=3Dy, firedtv
    silently loses support for remote control input.
  - The respective firedtv parts are of course made dependent on
    CONFIG_DVB_FIREDTV.  In this case, only
    drivers/media/firewire/firedtv.h and drivers/media/firewire/Makefile
    are minimally affected.

So, if implemented like that, the special case of CONFIG_FIREWIRE_NET=3Dy &&
CONFIG_IPV6=3Dm would mean that firewire-net would be built but would lack
RFC 3146 support.

With a little bit more Kconfig related effort one could solve it such that
CONFIG_FIREWIRE_NET=3Dy && CONFIG_IPV6=3Dm would actually put RFC 3146 supp=
ort
into firewire-net but would force it to be built modular instead of
statically.

Not sure which way is preferrable.  Cc'ing netdev.

In case of CONFIG_IPV6=3Dn however, people should still be able to build
firewire-net with its current RFC 2734-only feature set.
--=20
Stefan Richter
-=3D=3D=3D=3D=3D-=3D=3D=3D-=3D ---=3D -=3D=3D--
http://arcgraph.de/sr/



