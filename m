Subject: Re: [git pull] FireWire fixes
From: Maxim Levitsky <maximlevitsky@gmail.com>
In-Reply-To: <20100918000024.4334.qmail@stuge.se>
References: <tkrat.b186ea3830d71c45@s5r6.in-berlin.de>
	<1284764773.2804.7.camel@maxim-laptop>
	<4C93FCC7.9040406@s5r6.in-berlin.de>
	<20100918000024.4334.qmail@stuge.se>
Date: Sat, 18 Sep 2010 02:02:33 +0200
Message-ID: <1284768153.2741.5.camel@maxim-laptop>
Mime-Version: 1.0
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Peter Stuge <peter@stuge.se>
Cc: Linus Torvalds <torvalds@linux-foundation.org>, Andrew Morton <akpm@linux-foundation.org>, Stefan Richter <stefanr@s5r6.in-berlin.de>, linux1394-devel@lists.sourceforge.net, linux-kernel@vger.kernel.org

On Sat, 2010-09-18 at 02:00 +0200, Peter Stuge wrote: 
> Stefan Richter wrote:
> > > Cable disconection/reconnection still results in the link loss till
> > > ifconfig down/up.
> > 
> > Surely a higher-level problem somewhere in firewire-net.
> 
> How to deal with cable glitch? The cable might as well never be
> attached again. A timeout? How long? There's a timeout also in SBP-2 IIRC?
Not that.
I mean I expect that if I plug the cable in, I expect the interface to
start working right away, without need of ifconfig up/down as is the
case with ethernet.
(assuming that I did set the IP of the interface beforehand).

Best regards,
Maxim Levitsky




