From: "Kurt Konolige" <konolige@AI.SRI.COM>
Subject: RE: Patch for setting root reliably
Message-ID: <000e01c27946$e50bc2a0$2b416b82@ai.sri.com>
MIME-Version: 1.0
In-Reply-To: <20021021203438.GO536@phunnypharm.org>
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Mon Oct 21 14:20:04 2002
Content-Type: text/plain;
	charset="us-ascii"
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Ben Collins <bcollins@debian.org>
Cc: linux1394-devel@lists.sourceforge.net

About (1) below: actually, I did explain this, in some detail; here's an
attached message (among many).

About (2) below: I find it hard to believe that if I fix ohci1394.c, you
can't add that fix because it won't fix something else.  I looked briefly at
the pcilynx code, and I'm just not competent to say what should be done
there.  Alternatively, if the handle_selfid() call can be moved past the bus
interrupt reset in the ohci1394 code, that would fix things, too.  But
again, I don't know enough about the whole system to know if this is ok.

Cheers --Kurt

> -----Original Message-----
> From: Ben Collins [mailto:bcollins@debian.org]
> Sent: Monday, October 21, 2002 1:35 PM
> To: Kurt Konolige
> Subject: Re: Patch for setting root reliably
>
>
> On Mon, Oct 21, 2002 at 01:27:01PM -0700, Kurt Konolige wrote:
> > Ben, I just told you -- the system hasn't cleared bus reset
> when it calls
> > hpsb_selfid_complete, so you can't put the check for cycle master there,
> > because you can't issue another bus reset, as you have to.  See also the
> > code in hspb_selfid_complete() itself -- there's a FIXME I pointed out
> > (which did make it into the code), where a bus reset is issued
> for another
> > reason; but it won't work.  Maybe the solution is to move the
> > hpsb_selfid_complete() call to after the bus reset int is cleared in
> > ohci1394.c; but I didn't want to muck with the code that much.
> If you can
> > do this, then I can put my patch into hpsb_selfid_complete, and
> the FIXME
> > should go away.
>
> Fair enough, but there's two points out of this:
>
> 1) You didn't explain much of this when you sent the patch. That
> would have avoided the problem.
>
> 2) It still, in it's current state cannot be applied, since it doesn't
> do anything for pcilynx.
>
> How about looking at where the bus reset is cleared, and putting in a
> callback there to do all this sanity checking (including the one where
> you placed teh FIXME).
>
> --
> Debian     - http://www.debian.org/
> Linux 1394 - http://www.linux1394.org/
> Subversion - http://subversion.tigris.org/
> Deqo       - http://www.deqo.com/




