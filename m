Message-ID: <47D50502.1010403@s5r6.in-berlin.de>
Date: Mon, 10 Mar 2008 10:53:06 +0100
From: Stefan Richter <stefanr@s5r6.in-berlin.de>
MIME-Version: 1.0
Subject: Re: optic fiber repeaters support status
References: <20080309220225.GA3411@netgate.macqel>	<47D460BB.8050705@php-site.de>	<20080309221944.GA3863@netgate.macqel>
	<47D466A5.9000804@s5r6.in-berlin.de> <47D4F17D.6050702@php-site.de>
In-Reply-To: <47D4F17D.6050702@php-site.de>
Content-Type: text/plain; charset=ISO-8859-1
Content-Transfer-Encoding: 8bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: =?ISO-8859-1?Q?Matthias_H=E4nel?= <matthias@php-site.de>
Cc: linux1394-devel@lists.sourceforge.net, Philippe De Muyter <phdm@localhost>

Matthias Hänel wrote:
> @Phillipe: You wrote you are using a 1394b repeater. Actually, the 
> repeater must support 1394a arbitration as well otherwise it is not
> compliant. Do you know the chipset of the repeater? I know tsb43
> and tsb81 from TI are working properly.

Well, strictly spoken, it could still be compliant (to specs) without
legacy ( = 1394a) arbitration support, but wouldn't be compatible (to
Philippe's camera and card).  You are of course right though; Philippe
needs bilingual cable ports on those repeaters.  If they aren't, he
could add a bilingual 1394b cable repeater between camera and cable port
of the optic repeater, and the same between optic repeater and card or
swap it for a 1394b card.

However, the usually used 1394b PHYs support bilingual cable ports and
there is no reason to not wire them up as bilingual ports.  Plus,
1394a--1394b adapter cables should have a 9-pin plug which only fits
into bilingual ports, not into beta-only ports.  IOW missing 1394a
compatibility of 1394b ports would already be apparent from the fact
that the respective cables wouldn't fit.

> When it comes to isochronous transfer there may be another problem in
> your whole system. Many fiberoptic transceivers are not able to run at
> S400 or even S800. They just run at S100. You should just try one run
> with S100 to make sure this works properly. It's pretty easy to setup
> with coriander (keep in mind the maximum bandwith of 1023 Byte).

True, and I forgot to mention it when I wrote we had S400B...S100B
support in our drivers:  The transmission speed which the drivers figure
out is only applied to asynchronous transactions, transparent to
applications.  Alas the application or libraries can't query the drivers
about which transmission speed to choose for isochronous I/O.  The user
has to set a proper speed and a matching maximum payload on his own.
(Philippe's initial post indicated though that he didn't even come far
enough to attempt isochronous reception.)
-- 
Stefan Richter
-=====-==--- --== -=-=-
http://arcgraph.de/sr/



