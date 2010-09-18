Message-ID: <20100918000024.4334.qmail@stuge.se>
Date: Sat, 18 Sep 2010 02:00:23 +0200
From: Peter Stuge <peter@stuge.se>
Subject: Re: [git pull] FireWire fixes
References: <tkrat.b186ea3830d71c45@s5r6.in-berlin.de>
	<1284764773.2804.7.camel@maxim-laptop>
	<4C93FCC7.9040406@s5r6.in-berlin.de>
MIME-Version: 1.0
In-Reply-To: <4C93FCC7.9040406@s5r6.in-berlin.de>
Content-Type: text/plain; charset=us-ascii
Content-Transfer-Encoding: 8bit
Content-Disposition: inline
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Stefan Richter <stefanr@s5r6.in-berlin.de>
Cc: Andrew Morton <akpm@linux-foundation.org>, linux1394-devel@lists.sourceforge.net, Linus Torvalds <torvalds@linux-foundation.org>, linux-kernel@vger.kernel.org

Stefan Richter wrote:
> > Cable disconection/reconnection still results in the link loss till
> > ifconfig down/up.
> 
> Surely a higher-level problem somewhere in firewire-net.

How to deal with cable glitch? The cable might as well never be
attached again. A timeout? How long? There's a timeout also in SBP-2 IIRC?


//Peter



