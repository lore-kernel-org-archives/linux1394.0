Subject: Re: [PATCH 0/3] New firewire stack
From: Benjamin Herrenschmidt <benh@kernel.crashing.org>
In-Reply-To: <4575BF51.1070109@s5r6.in-berlin.de>
References: <20061205052229.7213.38194.stgit@dinky.boston.redhat.com>
	<1165297363.29784.54.camel@localhost.localdomain>
	<20061204.230502.35014139.davem@davemloft.net>
	<4575A170.2030805@redhat.com>  <4575BF51.1070109@s5r6.in-berlin.de>
Date: Wed, 06 Dec 2006 08:41:49 +1100
Message-Id: <1165354909.5469.11.camel@localhost.localdomain>
Mime-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: quoted-printable
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Stefan Richter <stefanr@s5r6.in-berlin.de>
Cc: Kristian =?ISO-8859-1?Q?H=F8gsberg?= <krh@redhat.com>, linux1394-devel@lists.sourceforge.net, David Miller <davem@davemloft.net>, linux-kernel@vger.kernel.org

On Tue, 2006-12-05 at 19:49 +0100, Stefan Richter wrote:
> Kristian H=C3=B8gsberg wrote:
> > David Miller wrote:
> >> From: Benjamin Herrenschmidt <benh@kernel.crashing.org>
> >>>  DO NOT USE BITFIELDS FOR DATA ON THE WIRE !!!
>=20
> Actually we do so in some places of the existing FireWire drivers.
> Didn't go wrong so far. :-)

Yeah, because you used=20

#if defined __BIG_ENDIAN_BITFIELD

and

#if defined __LITTLE_ENDIAN_BITFIELD

which relies on the fact that it -seems- that by luck, gcc only has two
representations around and they match little/big endian archs (though
have we verified that is always correct, especially between 32 and 64
bits archs ?)

It's still wrong to do.

Cheers,
Ben.





