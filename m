From: Ben Collins <bcollins@debian.org>
Subject: Re: RFC: raw1394 change
Message-ID: <20021013210216.GA1002@phunnypharm.org>
References: <20021013154126.GD567@phunnypharm.org> <m3k7kmnndm.fsf@localhost.localdomain>
Mime-Version: 1.0
In-Reply-To: <m3k7kmnndm.fsf@localhost.localdomain>
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Sun Oct 13 14:03:05 2002
Content-Type: text/plain; charset=us-ascii
Content-Transfer-Encoding: 8bit
Content-Disposition: inline
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Kristian Hogsberg <hogsberg@users.sourceforge.net>
Cc: aeb@linux1394.org, linux1394-devel@lists.sourceforge.net

On Sun, Oct 13, 2002 at 09:35:01PM +0200, Kristian Hogsberg wrote:
> Ben Collins <bcollins@debian.org> writes:
> 
> > Andreas, can you make sure that this patch is not insane or that I am
> > missing something obvious?
> > 
> > queue_complete_cb() always takes the request as it's argument, so it
> > seems only safe to initialize the tq using that, rather than delay it.
> > 
> > I'm getting ready to replace the use of tqueue/workqueue for our package
> > complete queue (because I currently have it broken, I'll explain that
> > later), and this change will make it a bit easier to do cleanly.
> 
> About all this workqueue stuff: I think we should remove the callback
> queue entirely from hpsb_packet and just have a function pointer and a
> callback data field instead.  When the packet completes or fails we
> just call the function:
> 
>         struct hpsb_packet {
>                 ...
>                 void (*complete)(void *data);
>                 void *callback_data;
>         }

That doesn't allow for multiple callbacks though.

I've basically done exactly what you show, but still retaining the list.

> Furthermore, with the above change, we could kill the state_changed
> semaphore in hpsb_packet and rewrite the blocking transaction
> primitives like this:

Hrmm...killing a semaphore is interesting...

-- 
Debian     - http://www.debian.org/
Linux 1394 - http://www.linux1394.org/
Subversion - http://subversion.tigris.org/
Deqo       - http://www.deqo.com/



