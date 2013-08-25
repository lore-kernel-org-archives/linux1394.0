Date: Sun, 25 Aug 2013 22:35:25 +0930
From: Jonathan Woithe <jwoithe@just42.net>
Subject: Re: jackd+ffado causes kernel lock ups
Message-ID: <20130825130525.GA10673@marvin.atrad.com.au>
References: <1377118976.933174892@f312.i.mail.ru>
	<20130824062151.GA20471@marvin.atrad.com.au>
	<20130824082705.GA20641@marvin.atrad.com.au>
	<20130824090309.GA20715@marvin.atrad.com.au>
	<20130824111228.1cb13f06@stein>
MIME-Version: 1.0
In-Reply-To: <20130824111228.1cb13f06@stein>
Content-Type: text/plain; charset=us-ascii
Content-Transfer-Encoding: 8bit
Content-Disposition: inline
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Stefan Richter <stefanr@s5r6.in-berlin.de>
Cc: ???????? <ilia_2s@mail.ru>, linux1394-devel@lists.sourceforge.net, ffado-devel@lists.sourceforge.net, jwoithe@just42.net, Andreas Hehn <ffado@noiseload.de>

> On Aug 24 Jonathan Woithe wrote:
> I have to leave it there for now (possibly until another day).  I plan to do
> an audit on how much data the RME driver transfers into the packet buffer in
> the iso callback.  If it overran the buffer passed to it perhaps that could
> cause troubles elsewhere (in libraw1394 or in other places).  Such a bug may
> also explain the seemingly random nature of it.

I have had a chance to look into this.  As far as I can tell the transmit
packets are not being over run.  The expected packet size is requested when
iso transmit is being set up, and data is not written beyond the expected
end point when filling the buffer in the callback.

I'm now wondering whether there is something about the data pattern when a
Fireface is in use which is triggering this problem.

Next up (possibly tomorrow) I'll try to understand what precisely triggers
the CTR discrepancy message to see if that sheds any light on things.

Regarding the issue of the kernel running out of memory (which is what
ultimately causes the freeze), what sort of things would FFADO have to do in
order to create this situation?  If for example the iso tx callback never
returned (due to a bug in userspace - FFADO in this case), could this cause
the firewire kernel driver to continuously allocate memory to store incoming
data, eventually causing memory exhaustion?  Are any other scenarios known
or suspected?

jonathan



