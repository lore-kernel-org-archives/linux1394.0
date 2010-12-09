Date: Fri, 10 Dec 2010 00:37:00 +0100
From: Stefan Richter <stefanr@s5r6.in-berlin.de>
Subject: Re: 1394 driver sending short packets
Message-ID: <20101210003700.5e6b65f3@stein>
In-Reply-To: <1291934758.20378.3.camel@maxim-laptop>
References: <C5029C549AA03148AF1B73C0F27DC86D01AD8415@mse2003.vanteonrdc.vanteon.com>
	<1291934758.20378.3.camel@maxim-laptop>
Mime-Version: 1.0
Content-Type: text/plain; charset=US-ASCII
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: "Thireos, Mike" <mthireos@vanteon.com>
Cc: linux1394-devel@lists.sourceforge.net

On Dec 10 Maxim Levitsky wrote:
> On Thu, 2010-12-09 at 09:46 -0500, Thireos, Mike wrote:
> > I am running Linux kernel 2.6.36 with libraw1394 2.0.6. 
> > 
> > When I send continuous async packets of 2048 bytes from one linux box
> > to
> > another, I receive a resource unavailable message after a few thousand
> > packets. In the 1394 analyzer I see that I am getting 'data error'
> > returned from the receiver because the payload is missing bytes. I
> > assume that this is a driver issue because the header and CRC is
> > provided by the driver.

The header is provided by the driver.  The CRCs are hardware-generated.

> > Does you know if this is a known issue and will it be included in the
> > 2.6.37 kernel?
> 
> AR until recently was very broken.
> Currently it still contains few issues, and recently Clemens rewrote it,
> and the rewrite works here flawlessly.
> 
> Please try the '[PATCH v3] firewire: ohci: AR rewrite' to see if helps,
> http://marc.info/?l=linux1394-devel&m=129075816828150&w=2
> 
> It should hit 2.6.38.

Some Async Reception fixes from Clemens are also already released in
2.6.37 and in 2.6.36.2.  They fix crashes and data corruption on the
receiver side.

However, your issue is obviously corruption on the transmitter side.
This can for example happen when the responder is slow, such that the
transaction layer on the transmitter decides to cancel the transaction.
(I.e., split transaction timeout was exceeded.)  This cancelling is
currently buggy and may result in corrupt data going out to the wire,
or worse.

If this happens to be the cause of your issue, you can try to work
around it until a fix is implemented:
# firecontrol <<< "w . . 0xfffff0000018 4 1"
increases the split transaction timeout from the default 100ms to
1100ms.  Run it on the requester.
-- 
Stefan Richter
-=====-==-=- ==-- -=-=-
http://arcgraph.de/sr/



