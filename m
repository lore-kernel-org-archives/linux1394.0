Subject: Re: RFC: raw1394 change
References: <20021013154126.GD567@phunnypharm.org>
	<m3k7kmnndm.fsf@localhost.localdomain>
	<20021013210216.GA1002@phunnypharm.org>
From: Kristian Hogsberg <hogsberg@users.sourceforge.net>
In-Reply-To: <20021013210216.GA1002@phunnypharm.org>
Message-ID: <m3vg46c99b.fsf@DK300KRH.bang-olufsen.dk>
MIME-Version: 1.0
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Sun Oct 13 14:36:02 2002
Content-Type: text/plain; charset=us-ascii
Content-Transfer-Encoding: 8bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Ben Collins <bcollins@debian.org>
Cc: Kristian Hogsberg <hogsberg@users.sourceforge.net>, aeb@linux1394.org, linux1394-devel@lists.sourceforge.net

Ben Collins <bcollins@debian.org> writes:

> On Sun, Oct 13, 2002 at 09:35:01PM +0200, Kristian Hogsberg wrote:
> > Ben Collins <bcollins@debian.org> writes:
> > 
> > > Andreas, can you make sure that this patch is not insane or that I am
> > > missing something obvious?
> > > 
> > > queue_complete_cb() always takes the request as it's argument, so it
> > > seems only safe to initialize the tq using that, rather than delay it.
> > > 
> > > I'm getting ready to replace the use of tqueue/workqueue for our package
> > > complete queue (because I currently have it broken, I'll explain that
> > > later), and this change will make it a bit easier to do cleanly.
> > 
> > About all this workqueue stuff: I think we should remove the callback
> > queue entirely from hpsb_packet and just have a function pointer and a
> > callback data field instead.  When the packet completes or fails we
> > just call the function:
> > 
> >         struct hpsb_packet {
> >                 ...
> >                 void (*complete)(void *data);
> >                 void *callback_data;
> >         }
> 
> That doesn't allow for multiple callbacks though.

No, but a few lines further down I write:

  There never is more than one callback queued and I cant see we will
  ever need that option.  So instead of adding more compatibility
  code, we use the simplest solution.  I realize this suggestion comes
  a bit late now that you've coded it all up...

I think the hpsb_packet struct is a bit overdesigned at that point,
and time has showed that we dont use the possibility of queueing
multiple callbacks.

> > Furthermore, with the above change, we could kill the state_changed
> > semaphore in hpsb_packet and rewrite the blocking transaction
> > primitives like this:
> 
> Hrmm...killing a semaphore is interesting...

Sure... what do you mean?

Kristian




