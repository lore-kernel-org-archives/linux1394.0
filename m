Message-ID: <50D4A219.7080807@linux-ipv6.org>
Date: Sat, 22 Dec 2012 02:53:29 +0900
From: YOSHIFUJI Hideaki <yoshfuji@linux-ipv6.org>
MIME-Version: 1.0
Subject: Re: IPv6 over Firewire
References: <50D49659.1000101@gmail.com>
In-Reply-To: <50D49659.1000101@gmail.com>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
List-Id: <linux1394-devel.lists.sourceforge.net>
To: stephan.gatzka@gmail.com
Cc: YOSHIFUJI Hideaki <yoshfuji@linux-ipv6.org>, netdev@vger.kernel.org, linux1394-devel@lists.sourceforge.net

(2012=E5=B9=B412=E6=9C=8822=E6=97=A5 02:03), Stephan Gatzka wrote:

> To make the address mapping to the firewire link layer RFC3146 mandates t=
o use neighbor discovery with a certain format of the source/target link-la=
yer address option.
>=20
> While it is not too complicated to build that up, I'm wondering how I can=
 reserve enough memory in the corresponding skb.
>=20
> One possibility is to introduce some option padding in ndisc_addr_option_=
pad() but I think that's somehow weird.
>=20
> The second option I see is to set needed_tailroom in struct netdevice for=
 firewire net devices. That's the way I would go for.
>=20
> Because I'm not really familiar with the whole network infrastructure in =
Linux, a confirmation for the way to go would be nice.

If you are talking about how to build NS/NA/RS/Redirect messages, you
can just use ndisc_opt_addr_space() and ndisc_fill_addr_option() here.

--yoshfuji



