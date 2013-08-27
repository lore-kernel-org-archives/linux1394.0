Message-ID: <521C6A7E.20505@ladisch.de>
Date: Tue, 27 Aug 2013 10:59:42 +0200
From: Clemens Ladisch <clemens@ladisch.de>
MIME-Version: 1.0
Subject: Re: [FFADO-devel] jackd+ffado causes kernel lock ups
References: <1377118976.933174892@f312.i.mail.ru>
	<20130824062151.GA20471@marvin.atrad.com.au>
	<20130824082705.GA20641@marvin.atrad.com.au>
	<20130824090309.GA20715@marvin.atrad.com.au>
	<20130824111228.1cb13f06@stein>
	<20130825130525.GA10673@marvin.atrad.com.au>
	<521B6420.70502@ladisch.de>
	<20130826234528.GD13779@marvin.atrad.com.au>
In-Reply-To: <20130826234528.GD13779@marvin.atrad.com.au>
Content-Type: text/plain; charset=us-ascii
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Jonathan Woithe <jwoithe@just42.net>
Cc: ffado-devel@lists.sourceforge.net, Stefan Richter <stefanr@s5r6.in-berlin.de>, linux1394-devel@lists.sourceforge.net

Jonathan Woithe wrote:
> What sort of things would cause the DMA context to stop within the kernel
> driver without such a request from libraw1394/ffado?

Hardware errors, or bugs in the kernel driver.

> Is it possible that the DMA context could stop but libraw1394 continue to
> request tx packets via callback?

A stopped context would not complete packets.  Does libraw1394 request
more packets when it doesn't get completion events?


Regards,
Clemens



