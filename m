From: Jody McIntyre <scjody@modernduck.com>
Subject: Re: Hotplug, 1394, and security
Message-ID: <20051129054308.GS20781@conscoop.ottawa.on.ca>
References: <20051125213209.GZ20781@conscoop.ottawa.on.ca> <43879E4F.1040109@s5r6.in-berlin.de> <20051127052836.GD20781@conscoop.ottawa.on.ca> <4389B72A.2040804@s5r6.in-berlin.de> <20051128223003.GO20781@conscoop.ottawa.on.ca> <438B9BE3.3070200@s5r6.in-berlin.de>
Mime-Version: 1.0
In-Reply-To: <438B9BE3.3070200@s5r6.in-berlin.de>
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Mon Nov 28 21:45:08 2005
Content-Type: text/plain; charset=us-ascii
Content-Transfer-Encoding: 8bit
Content-Disposition: inline
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Stefan Richter <stefanr@s5r6.in-berlin.de>
Cc: Freebob-devel <freebob-devel@lists.sourceforge.net>, linux-hotplug-devel@lists.sourceforge.net, 1394 devel <linux1394-devel@lists.sourceforge.net>

On Tue, Nov 29, 2005 at 01:08:03AM +0100, Stefan Richter wrote:

> What about naming it "streams" then?

OK.

> >Sure, but as far as I know, non-root processes do not need any access to
> >other PCs on the bus.
> 
> This means furthermore that only privileged users (e.g. root) should be 
> allowed to add unit directories to the local configROM, or generally to 
> manipulate the ROM.

I don't see how one follows from the other, but yes, that was my
intent.  Anything other than "streams", "arm", and async traffic will be
/dev/raw1394-only (or typically, root-only.)  If it's necessary to add
more types of packets to the list, we can certainly do that.

> OTOH the problem with phys DMA should rather be solved in the driver 
> stack which enables phys DMA.

I agree.  Unfortunately it's impossible to solve for everyone.  Most
sbp2 users will want it enabled, but security-conscious people will want
it off.  I don't know what a sane default is (so let's stick with what
we've got.. in any case, that's beyond the scope of this discussion.

Cheers,
Jody



