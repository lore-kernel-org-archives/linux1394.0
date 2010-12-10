Content-class: urn:content-classes:message
MIME-Version: 1.0
Subject: RE: 1394 driver sending short packets
Date: Fri, 10 Dec 2010 09:59:33 -0500
Message-ID: <C5029C549AA03148AF1B73C0F27DC86D01AD8518@mse2003.vanteonrdc.vanteon.com>
In-Reply-To: <4D01D75B.2050102@ladisch.de>
References: <C5029C549AA03148AF1B73C0F27DC86D01AD8415@mse2003.vanteonrdc.vanteon.com>	<1291934758.20378.3.camel@maxim-laptop>
	<20101210003700.5e6b65f3@stein> <4D01D75B.2050102@ladisch.de>
From: "Thireos, Mike" <mthireos@vanteon.com>
Content-Type: text/plain; charset="us-ascii"
Content-Transfer-Encoding: quoted-printable
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Clemens Ladisch <clemens@ladisch.de>, Stefan Richter <stefanr@s5r6.in-berlin.de>
Cc: linux1394-devel@lists.sourceforge.net

Actually, I am using PCI SIIG 1394a cards with the TI chip set. My
receiving machine is an iCore7 running nothing else than an application
that receives and transmits data using libraw1394.=20

It may make sense that the responder is overstressed to cause the data
error on the transmission side, but with no other load on the system it
seems to point to=20
inefficiencies or bugs in the kernel driver.

I assume the recent changes in 2.6.37 related to DMA and AR were for
this purpose?

-----Original Message-----
From: Clemens Ladisch [mailto:clemens@ladisch.de]=20
Sent: Friday, December 10, 2010 2:32 AM
To: Stefan Richter
Cc: Thireos, Mike; linux1394-devel@lists.sourceforge.net
Subject: Re: 1394 driver sending short packets

Stefan Richter wrote:
> On Dec 10 Maxim Levitsky wrote:
> > On Thu, 2010-12-09 at 09:46 -0500, Thireos, Mike wrote:
> > > When I send continuous async packets of 2048 bytes from one linux
box to
> > > another,

This is one of the tests that I ran for my AR rework.

> > > I receive a resource unavailable message after a few thousand
> > > packets. In the 1394 analyzer I see that I am getting 'data error'
> > > returned from the receiver because the payload is missing bytes.

I never got any errors for the transmitter side.

> > > I assume that this is a driver issue because the header and CRC is
> > > provided by the driver.
>=20
> The header is provided by the driver.  The CRCs are
hardware-generated.

Yes; software cannot generate a data error even if it wanted to.

> [...]
> However, your issue is obviously corruption on the transmitter side.
> This can for example happen when the responder is slow, such that the
> transaction layer on the transmitter decides to cancel the
transaction.
> (I.e., split transaction timeout was exceeded.)  This cancelling is
> currently buggy and may result in corrupt data going out to the wire,
> or worse.

That corrupt data is in packets that were not yet sent (completely) when
the cancelling happens, and only affects the packet contents, not the
length.

According to the spec, a controller truncates packets when it is not
able to read the packet data from memory fast enough.  Assuming that
this is the case, I conclude that your (Mike's) controller is connected
with a slow or overstressed PCI bus to the memory, and that you are not
using a controller from TI (those would switch to store-and-forward
operation if an underrun happens).


Regards,
Clemens



