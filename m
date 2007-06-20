Message-ID: <4678C664.3060308@joow.be>
Date: Wed, 20 Jun 2007 08:17:08 +0200
From: Pieter Palmers <pieterp@joow.be>
MIME-Version: 1.0
Subject: Re: [FFADO-devel] edirol fa-101 on debian (own kernel)
References: <20070515001823.0a2ab3e4.nova@viator.si>
	<46496E7E.40901@joow.be>	<46499295.8010009@s5r6.in-berlin.de>	<1182116889.4624.40.camel@wonko>	<4675B46F.5010102@s5r6.in-berlin.de>
	<467626F9.50409@joow.be>	<46767515.5080203@s5r6.in-berlin.de>
	<46767DBB.4010606@joow.be> <20070620031912.05b9f099.nova@viator.si>
In-Reply-To: <20070620031912.05b9f099.nova@viator.si>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 8bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: =?UTF-8?B?THVrYSBQcmluxI1pxI0gLyBOb3ZhIFZpYXRvcg==?= <nova@viator.si>
Cc: linux1394-devel@lists.sourceforge.net, ffado-devel@lists.sourceforge.net

Luka Prinčič / Nova Viator wrote:

> i will now try to put it to work on my thinkpad with a
> pccard-firewire interface, which seem to be somewhat of a problem.
> any suggestions? it seems to be a VIA chip. 16:00.0 FireWire (IEEE
> 1394): VIA Technologies, Inc. IEEE 1394 Host Controller (rev 80)

My first suggestion would be to be a little more precise about your 
problem :). And maybe the -dhw:1 option might help ( jackd ... -d 
freebob -d hw:1 ... )

Pieter



