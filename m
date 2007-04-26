Date: Thu, 26 Apr 2007 15:00:20 +0200
From: Philippe De Muyter <phdm@localhost>
Subject: Re: agere chip and repeater (Re: regression in repeater support)
Message-ID: <20070426130020.GA25094@ingate.macqel.be>
References: <20070424140906.GA23134@ingate.macqel.be>
	<20070425084130.GA18188@ingate.macqel.be>
	<20070425110911.GA23294@ingate.macqel.be>
	<20070425141928.GA28493@ingate.macqel.be>
	<463086B5.7090302@s5r6.in-berlin.de>
Mime-Version: 1.0
In-Reply-To: <463086B5.7090302@s5r6.in-berlin.de>
Content-Type: text/plain; charset=us-ascii
Content-Transfer-Encoding: 8bit
Content-Disposition: inline
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Stefan Richter <stefanr@s5r6.in-berlin.de>
Cc: linux1394-devel@lists.sourceforge.net, Dan Dennedy <dan@dennedy.org>

On Thu, Apr 26, 2007 at 01:02:13PM +0200, Stefan Richter wrote:
> Philippe De Muyter wrote:
[...]
> > My 10.2 machine was equipped with a Belkin baord with an Agere chip :
> > 	Agere Systems FW323 (rev 61)
> > this board does not work with my repeater.
> > 
> > With other boards, e.g.
> > 	VIA Technologies, Inc. IEEE 1394 Host Controller (rev 46),
> > 	Texas Instruments TSB12LV26 IEEE-1394 Controller (Link),
> > 	and another baord with a NEC chip
> > everything is fine.
> 
[...]
> 
> Did you test Linux 2.4 with the Agere chip + repeaters?  And it failed
> now too?

I had tested linux 2.4 + Texas Instruments + repeaters and it works.

I have now tested linux 2.4 + Agere + repeaters and it works also.
(lspci says "Lucent Microelectronics FW323 (rev 61)")

repeaters test summary (? = untested)

linux	chip	Texas	NEC	VIA	Agere
2.4.21		OK	?	?	OK
2.6-current	?	OK	OK	KO

Philippe



