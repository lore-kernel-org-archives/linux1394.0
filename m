From: Nishanth Aravamudan <nacc@us.ibm.com>
Subject: Re: [PATCH] 18/34: ieee1394/video1394: replace interruptible_sleep_on() with wait_event_interruptible()
Message-ID: <20050215005047.GC2403@us.ibm.com>
References: <20050126001044.GL12649@us.ibm.com> <20050215002049.GH9231@conscoop.ottawa.on.ca> <20050215003209.GB2403@us.ibm.com> <20050215004237.GI9231@conscoop.ottawa.on.ca>
Mime-Version: 1.0
In-Reply-To: <20050215004237.GI9231@conscoop.ottawa.on.ca>
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Mon Feb 14 16:52:13 2005
Content-Type: text/plain; charset=us-ascii
Content-Transfer-Encoding: 8bit
Content-Disposition: inline
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Jody McIntyre <scjody@modernduck.com>
Cc: linux1394-devel@lists.sourceforge.net, kernel-janitors@lists.osdl.org

On Mon, Feb 14, 2005 at 07:42:37PM -0500, Jody McIntyre wrote:
> On Mon, Feb 14, 2005 at 04:32:09PM -0800, Nishanth Aravamudan wrote:
> > [...]
> > 
> > I will look into it, but from a cursory glance, the #if 1 case uses
> > locking around the sleep, which is currently not supported by
> > wait_event*(). I have sent a patch to LKML regarding this issue and the
> > need, perhaps, for alternative wait_event*() style functions, such as
> > ones that accept locks as parameters.
> 
> In my copy, it _unlocks_ around the sleep.  I don't see why this
> couldn't be done with wait_event_interruptible (unlock, wait, lock).
> Can you produce a patch with that?  I'll find a video1394 user to test
> it.

Sorry for my mis-statement/lack of clarity. In my copy, it also unlocks
around the sleep... The problem is that wait_event*() should be used in
such a way that the while-loop is not at all necessary (ideally).
Instead, we'll have a while-loop around the unlock-wait_event-lock code,
which is just ugly to me, as wait_event is just a macro around another
while loop. The real solution is wait_event_interruptible_lock().
Hopefully I can get such a macro accepted into mainline sooner or
later...

I'm assuming the locking is done this way so that other variables protected by
the same lock can be changed while this one sleeps?

Thanks,
Nish



