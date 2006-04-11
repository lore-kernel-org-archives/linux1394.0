From: Jonathan Woithe <jwoithe@localhost>
Message-Id: <200604120217.k3C2HNAe005819@auster.physics.adelaide.edu.au>
Subject: Re: libraw1394: access to iso cycle counter?
In-Reply-To: <200604111827.58706.dan@dennedy.org> from "Dan Dennedy" at Apr 11, 2006 06:27:58 PM
MIME-Version: 1.0
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Tue Apr 11 19:14:04 2006
Content-Type: text/plain; charset=us-ascii
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Dan Dennedy <dan@dennedy.org>
Cc: linux1394-devel@lists.sourceforge.net, Jonathan Woithe <jwoithe@localhost>

Hi Dan

> > Another libraw1394 question: is it possible for userspace to gain access
> > to the *current* value of the iso cycle timer?
> 
> with libraw1394, you can perform a read against the local node id using, 
> quadlet_t buf;
> raw1394_read(handle, raw1394_get_local_id(handle), CSR_REGISTER_BASE | 
> CSR_CYCLE_TIME, 1, &buf);

Thanks for this.  I actually stumbled across this idea earlier this morning
in the list archives from 2003 but hadn't had a chance to follow up.  This
makes perfect sense now I think about it.  Not sure why it didn't occur to
me to try this to be honest - it probably has something to do with the lack
of sleep in recent days. :)

> Also, the iso callbacks provide a cycle count, that can be useful for
> certain things.

Indeed.

> I think reviewing the libiec61883 source code may be very helpful for 
> you to understand how to use libraw1394 ARM and iso.

Yes, thanks for the pointer to libiec61883 and ARM in particular.  I
did see reference to the ARM stuff in raw1394's documentation but I
couldn't see based on its description how it might apply to my situation.
Anyway, the libiec61883 source is a good reference - thanks again.

Regards
  jonathan



