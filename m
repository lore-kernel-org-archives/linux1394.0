From: Ben Collins <bcollins@debian.org>
Subject: Re: Call for patches
Message-ID: <20040405162418.GG13168@phunnypharm.org>
References: <20040401153735.GV13168@phunnypharm.org> <200404050006.45151.dtor_core@ameritech.net>
Mime-Version: 1.0
In-Reply-To: <200404050006.45151.dtor_core@ameritech.net>
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Mon Apr  5 09:37:15 2004
Content-Type: text/plain; charset=us-ascii
Content-Transfer-Encoding: 8bit
Content-Disposition: inline
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Dmitry Torokhov <dtor_core@ameritech.net>
Cc: linux1394-devel@lists.sourceforge.net

On Mon, Apr 05, 2004 at 12:06:45AM -0500, Dmitry Torokhov wrote:
> On Thursday 01 April 2004 10:37 am, Ben Collins wrote:
> > Can I get people to resend patches to me that have not been merged in
> > the repo? I've got some time to get things merged and sync with Linus
> > again.
> > 
> 
> Please consider my trailing whitespace fixing patches and the patch curing
> race between hpsb_packet_sent and hpsb_packet_received. They are at:
> 
> http://www.geocities.com/dt_or/ieee1394/

I can't see how your race fix could even work.

Consider that skb_unlink and skb_queue_tail both grab list lock. How
could it be a problem that it unlinks from hpsbpkt_queue and then adds
it back to the tail?

The only problem I can see is that after it takes it off the list, an
interrupt comes in that calls hpsb_packet_received, which would add it
back to the completion list while it is still being processed.

Sounds really bad to me. Anyway, I would think the better thing is to
hold the hpsbpkt_queue.lock while we are processing the queue in
hpsbpkt_thread.

Have you really seen the case in hpsb_packet_sent where the packet is on
the hpsbpkt_queue and gets unlinked/requeued, or were you just guessing?

-- 
Debian     - http://www.debian.org/
Linux 1394 - http://www.linux1394.org/
Subversion - http://subversion.tigris.org/
WatchGuard - http://www.watchguard.com/



