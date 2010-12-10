Message-ID: <4D024FB1.9040809@ladisch.de>
Date: Fri, 10 Dec 2010 17:05:05 +0100
From: Clemens Ladisch <clemens@ladisch.de>
MIME-Version: 1.0
Subject: Re: 1394 driver sending short packets
References: <C5029C549AA03148AF1B73C0F27DC86D01AD8415@mse2003.vanteonrdc.vanteon.com>	<1291934758.20378.3.camel@maxim-laptop>
	<20101210003700.5e6b65f3@stein> <4D01D75B.2050102@ladisch.de>
	<C5029C549AA03148AF1B73C0F27DC86D01AD8518@mse2003.vanteonrdc.vanteon.com>
In-Reply-To: <C5029C549AA03148AF1B73C0F27DC86D01AD8518@mse2003.vanteonrdc.vanteon.com>
Content-Type: text/plain; charset=us-ascii
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: "Thireos, Mike" <mthireos@vanteon.com>
Cc: Stefan Richter <stefanr@s5r6.in-berlin.de>, linux1394-devel@lists.sourceforge.net

Thireos, Mike wrote:
> Actually, I am using PCI SIIG 1394a cards with the TI chip set.

There are many TI chip sets.  I'd guess yours is a TSB43AB23.

> My receiving machine is an iCore7 running nothing else than an
> application that receives and transmits data using libraw1394. 
> 
> It may make sense that the responder is overstressed to cause the data
> error on the transmission side, but with no other load on the system it
> seems to point to inefficiencies or bugs in the kernel driver.

Data errors cannot be caused by software, and result from some problem
on the sending computer.  What is your sending machine?

> I assume the recent changes in 2.6.37 related to DMA and AR were for
> this purpose?

No, those were for crashes that happened when the driver tried to
interpret received packets.


Regards,
Clemens



