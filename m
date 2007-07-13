Date: Fri, 13 Jul 2007 02:28:48 +0200
From: Luka Princic / Nova Viator <nova@viator.si>
Subject: freeze problems with edirol fa-101 on laptop with cardbus firewire
	card - fa-101 ruled out
Message-Id: <20070713022848.d89e19fd.nova@viator.si>
In-Reply-To: <4678C664.3060308@joow.be>
References: <20070515001823.0a2ab3e4.nova@viator.si> <46496E7E.40901@joow.be>
	<46499295.8010009@s5r6.in-berlin.de>
	<1182116889.4624.40.camel@wonko>
	<4675B46F.5010102@s5r6.in-berlin.de> <467626F9.50409@joow.be>
	<46767515.5080203@s5r6.in-berlin.de> <46767DBB.4010606@joow.be>
	<20070620031912.05b9f099.nova@viator.si> <4678C664.3060308@joow.be>
Mime-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: linux1394-devel@lists.sourceforge.net, ffado-devel@lists.sourceforge.net

On Wed, 20 Jun 2007 08:17:08 +0200
Pieter Palmers <pieterp@joow.be> wrote:

> Luka Prinčič / Nova Viator wrote:
> 
> > i will now try to put it to work on my thinkpad with a
> > pccard-firewire interface, which seem to be somewhat of a problem.
> > any suggestions? it seems to be a VIA chip. 16:00.0 FireWire (IEEE
> > 1394): VIA Technologies, Inc. IEEE 1394 Host Controller (rev 80)
> 
> My first suggestion would be to be a little more precise about your 
> problem :). And maybe the -dhw:1 option might help ( jackd ... -d 
> freebob -d hw:1 ... )

hi all

a while ago i reported some freeze problems connecting my edirol fa-101
to my thinkpad laptop using a cardbus firewire card. 
http://sourceforge.net/mailarchive/forum.php?thread_name=20070515001823.0a2ab3e4.nova%40viator.si&forum_name=ffado-devel

i just wanted to report that i eliminated fa-101 as a problem, because
i finally managed to find a dv cam which i connected to this cardbus
firewire card and that caused a freeze too.

i'm not sure how to handle this now, but i guess i will be looking for
another cardbus pcmcia card. the card i'm using was bought through
thomman.de and it's a "SUNIX 1394A cardBus" and is reported as
16:00.0 FireWire (IEEE 1394): VIA Technologies, Inc. IEEE 1394 Host
Controller (rev 80) with lspci.


as i wrote before fa-101 works fine on my other machine with a pci
firewire card. thanks to freebob efforts! thanks everyone for that!


l, luka
-- 
If something has not yet gone wrong then it would ultimately have been
beneficial for it to go wrong.

+ http://viator.si



