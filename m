Subject: Re: 1394 driver sending short packets
From: Maxim Levitsky <maximlevitsky@gmail.com>
In-Reply-To: <C5029C549AA03148AF1B73C0F27DC86D01AD8415@mse2003.vanteonrdc.vanteon.com>
References: <C5029C549AA03148AF1B73C0F27DC86D01AD8415@mse2003.vanteonrdc.vanteon.com>
Date: Fri, 10 Dec 2010 00:45:58 +0200
Message-ID: <1291934758.20378.3.camel@maxim-laptop>
Mime-Version: 1.0
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: "Thireos, Mike" <mthireos@vanteon.com>
Cc: linux1394-devel@lists.sourceforge.net

On Thu, 2010-12-09 at 09:46 -0500, Thireos, Mike wrote:
> I am running Linux kernel 2.6.36 with libraw1394 2.0.6. 
> 
> When I send continuous async packets of 2048 bytes from one linux box
> to
> another, I receive a resource unavailable message after a few thousand
> packets. In the 1394 analyzer I see that I am getting 'data error'
> returned from the receiver because the payload is missing bytes. I
> assume that this is a driver issue because the header and CRC is
> provided by the driver.
> 
>  
> 
> Does you know if this is a known issue and will it be included in the
> 2.6.37 kernel?

AR until recently was very broken.
Currently it still contains few issues, and recently Clemens rewrote it,
and the rewrite works here flawlessly.

Please try the '[PATCH v3] firewire: ohci: AR rewrite' to see if helps,
http://marc.info/?l=linux1394-devel&m=129075816828150&w=2

It should hit 2.6.38.

Best regards,
	Maxim Levitsky




