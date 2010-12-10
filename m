Message-ID: <4D01D75B.2050102@ladisch.de>
Date: Fri, 10 Dec 2010 08:31:39 +0100
From: Clemens Ladisch <clemens@ladisch.de>
MIME-Version: 1.0
Subject: Re: 1394 driver sending short packets
References: <C5029C549AA03148AF1B73C0F27DC86D01AD8415@mse2003.vanteonrdc.vanteon.com>	<1291934758.20378.3.camel@maxim-laptop>
	<20101210003700.5e6b65f3@stein>
In-Reply-To: <20101210003700.5e6b65f3@stein>
Content-Type: text/plain; charset=us-ascii
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Stefan Richter <stefanr@s5r6.in-berlin.de>
Cc: "Thireos, Mike" <mthireos@vanteon.com>, linux1394-devel@lists.sourceforge.net

Stefan Richter wrote:
> On Dec 10 Maxim Levitsky wrote:
> > On Thu, 2010-12-09 at 09:46 -0500, Thireos, Mike wrote:
> > > When I send continuous async packets of 2048 bytes from one linux box to
> > > another,

This is one of the tests that I ran for my AR rework.

> > > I receive a resource unavailable message after a few thousand
> > > packets. In the 1394 analyzer I see that I am getting 'data error'
> > > returned from the receiver because the payload is missing bytes.

I never got any errors for the transmitter side.

> > > I assume that this is a driver issue because the header and CRC is
> > > provided by the driver.
> 
> The header is provided by the driver.  The CRCs are hardware-generated.

Yes; software cannot generate a data error even if it wanted to.

> [...]
> However, your issue is obviously corruption on the transmitter side.
> This can for example happen when the responder is slow, such that the
> transaction layer on the transmitter decides to cancel the transaction.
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



