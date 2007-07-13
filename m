Message-ID: <469724B3.3030608@s5r6.in-berlin.de>
Date: Fri, 13 Jul 2007 09:07:31 +0200
From: Stefan Richter <stefanr@s5r6.in-berlin.de>
MIME-Version: 1.0
Subject: Re: freeze problems with edirol fa-101 on laptop with cardbus firewire
	card - fa-101 ruled out
References: <20070515001823.0a2ab3e4.nova@viator.si>
	<46496E7E.40901@joow.be>	<46499295.8010009@s5r6.in-berlin.de>	<1182116889.4624.40.camel@wonko>	<4675B46F.5010102@s5r6.in-berlin.de>
	<467626F9.50409@joow.be>	<46767515.5080203@s5r6.in-berlin.de>
	<46767DBB.4010606@joow.be>	<20070620031912.05b9f099.nova@viator.si>
	<4678C664.3060308@joow.be> <20070713022848.d89e19fd.nova@viator.si>
In-Reply-To: <20070713022848.d89e19fd.nova@viator.si>
Content-Type: text/plain; charset=ISO-8859-1
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Luka Princic / Nova Viator <nova@viator.si>
Cc: linux1394-devel@lists.sourceforge.net, ffado-devel@lists.sourceforge.net

Luka Princic / Nova Viator wrote:
> the card i'm using was bought through
> thomman.de and it's a "SUNIX 1394A cardBus" and is reported as
> 16:00.0 FireWire (IEEE 1394): VIA Technologies, Inc. IEEE 1394 Host
> Controller (rev 80) with lspci.

Is it a 3-port card or 2-port card?
http://www.sunix.com.tw/it/en/Product_Sub.php?cate=2&class_a_id=23&class_b_id=65

I have a card whose package was branded as Digitus (no brand on the card
itself) and which looks exactly like the 3-port Sunix card.  Alas it has
a different chip than your card:
06:00.0 FireWire (IEEE 1394): VIA Technologies, Inc. IEEE 1394 Host
Controller (rev 46)

But I also have an onboard chip which seems to be the sam as on your card:
05:04.0 FireWire (IEEE 1394): VIA Technologies, Inc. IEEE 1394 Host
Controller (rev 80)

I observed no problem with it, but I haven't tried it with a
streaming-capable device yet.  Right now I have not much time for tests;
what we need is a kernel panic message (which can be difficult to get,
may require serial console or netconsole) and ideally a way to reproduce
the problem.  I could try sometime, but don't know when.  Your card
might be defective though, and if so, the maximum we would be unable to
make it fully operational.  But that's just speculation for now.
-- 
Stefan Richter
-=====-=-=== -=== -==-=
http://arcgraph.de/sr/



