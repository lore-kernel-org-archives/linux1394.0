From: Jody McIntyre <scjody@modernduck.com>
Subject: Re: Fw: [PPC] 2.6.14.1: Loading FireWire disk fails. Fix: "modprobe ieee1394 disable_irm=1"
Message-ID: <20051205211748.GI19441@conscoop.ottawa.on.ca>
References: <20051113235642.37d64de1.akpm@osdl.org> <438D652F.1060603@s5r6.in-berlin.de> <20051202000708.GE5526@conscoop.ottawa.on.ca> <4390022C.7010907@s5r6.in-berlin.de>
Mime-Version: 1.0
In-Reply-To: <4390022C.7010907@s5r6.in-berlin.de>
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Mon Dec  5 13:20:03 2005
Content-Type: text/plain; charset=us-ascii
Content-Transfer-Encoding: 8bit
Content-Disposition: inline
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Stefan Richter <stefanr@s5r6.in-berlin.de>
Cc: linux1394-devel@lists.sourceforge.net, Andrew Morton <akpm@osdl.org>, Wolfgang Pfeiffer <roto@gmx.net>

On Fri, Dec 02, 2005 at 09:13:32AM +0100, Stefan Richter wrote:
> [...]
> My proposal: Force CMC root -> read bus info blocks -> publish broadcast 
>  channel and validity bit.
> 
> If we put the BC channel stuff after reading of bus info blocks, we have 
> the *same* as 2.6.13 and before in this respect. Only the force-CMC-root 
> bus reset will then remain as first action taken by nodemgr after a bus 
> reset. IMO it is the sanest strategy to perform the bus reset first.

I just don't want to change things to a _third_ order of doing things
unless necessary, since as we've seen devices do behave in unexpected
ways.  Fortunately, it doesn't seem to be necessary.

> Moreover, as soon as we implement gap count optimization, there will be 
> even more of bus resets triggered by nodemgr. Again, IMO this should 
> happen before ROM reading starts. (I hoped to implement gap count 
> optimization before the end of the year. However I am not sure what to 
> do first: SBP-2 transactions in non-atomic context; or bus manager 
> contention plus gap count optimization. Probably the former.)

Go for the sbp2 stuff, because there's a _chance_ I'll have time for the
gap count stuff.  A small chance, given the other things I'm hoping to
do first, but stiff :)

> Will it be safe with those whacky SBP-2 bridges to read 
> BROADCAST_CHANNEL when they didn't like to have it written? :-)

The standard says "yes" for what it's worth.  I guess we'll see :)

> >As an aside, writing BROADCAST_CHANNEL to other nodes is a "may", not a
> >"must" in the standard so we don't have to do it in the first place.
> 
> Correct.
> 
> >OSX 10.4 does not do it. 
> 
> How do you know that? By looking at the code, or by logging incomig 
> requests on a Linux node? If the latter, make sure it wasn't handled 
> transparently by hardware, thus did not involve the low-level driver's 
> interrupt handler.

Snooping the bus using pcilynx.  Incidentally, OSX also does not
implement a bus manager, which surprises me.  The only device I've seen
that does is my PreSonus FIRESTATION of all things.  Another thing I
noticed is that OSX reads ConfigROMs sequentially, quadlet by quadlet,
disregarding max_rom (since quadlets will always work.)  This may be
worth emulating if we end up rewriting our ConfigROM code.  They do read
multiple devices in parallel too (probably using multiple threads.)


Cheers,
Jody




