Subject: Re: [PATCH 3/3] firewire: Consolidate packet-per-buffer payloads
From: David Moore <dcm@MIT.EDU>
In-Reply-To: <48B4811F.7010105@s5r6.in-berlin.de>
References: <1219726887.9741.32.camel@pisces.mit.edu>
	<1219727449.9741.42.camel@pisces.mit.edu>
	<48B4811F.7010105@s5r6.in-berlin.de>
Date: Tue, 26 Aug 2008 16:12:46 -0700
Message-Id: <1219792366.8337.4.camel@dmoore.corp.google.com>
Mime-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Stefan Richter <stefanr@s5r6.in-berlin.de>
Cc: linux1394-devel@lists.sourceforge.net

On Wed, 2008-08-27 at 00:18 +0200, Stefan Richter wrote:
> (But one thing which I will try to do is to look at what's left in the 
> tasklet after your patches.  Perhaps there are parts which can be 
> sensibly moved into the irq_handler, for the reasons that Pieter 
> mentioned here recently.)

Yeah, I considering moving stuff out of the tasklet, but it is still
necessary to walk the descriptor list after an interrupt to count how
many events we need to queue.  Considering that it is non-constant
runtime, it's probably wise to keep it in the tasklet for now.

However, it would be possible to significantly speed that up by keeping
track in a separate list the locations of each descriptor that has its
interrupt flag set.  Then, you only need to check those descriptors for
completion after the interrupt and not bother with the ones in between.
That would make it efficient enough to move to the irq handler instead
of the tasklet.

It would be a good little patch for someone to work on, or maybe I'll
take a crack at it in the future.

-David




