From: "Kurt Konolige" <konolige@AI.SRI.COM>
Subject: RE: Patch for setting root reliably
Message-ID: <000f01c27947$2e789ad0$2b416b82@ai.sri.com>
MIME-Version: 1.0
Content-Type: multipart/mixed;
	boundary="----=_NextPart_000_0010_01C2790C.8219C2D0"
In-Reply-To: 
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Mon Oct 21 14:22:02 2002
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Ben Collins <bcollins@debian.org>
Cc: linux1394-devel@lists.sourceforge.net

This is a multi-part message in MIME format.

------=_NextPart_000_0010_01C2790C.8219C2D0
Content-Type: text/plain;
	charset="us-ascii"
Content-Transfer-Encoding: 7bit

As usual, I forgot the attachment...kk

> -----Original Message-----
> From: Kurt Konolige
> Sent: Monday, October 21, 2002 2:15 PM
> To: Ben Collins
> Cc: linux1394-devel@lists.sourceforge.net
> Subject: RE: Patch for setting root reliably
>
>
> About (1) below: actually, I did explain this, in some detail;
> here's an attached message (among many).
>
> About (2) below: I find it hard to believe that if I fix
> ohci1394.c, you can't add that fix because it won't fix something
> else.  I looked briefly at the pcilynx code, and I'm just not
> competent to say what should be done there.  Alternatively, if
> the handle_selfid() call can be moved past the bus interrupt
> reset in the ohci1394 code, that would fix things, too.  But
> again, I don't know enough about the whole system to know if this is ok.
>
> Cheers --Kurt
>
> > -----Original Message-----
> > From: Ben Collins [mailto:bcollins@debian.org]
> > Sent: Monday, October 21, 2002 1:35 PM
> > To: Kurt Konolige
> > Subject: Re: Patch for setting root reliably
> >
> >
> > On Mon, Oct 21, 2002 at 01:27:01PM -0700, Kurt Konolige wrote:
> > > Ben, I just told you -- the system hasn't cleared bus reset
> > when it calls
> > > hpsb_selfid_complete, so you can't put the check for cycle
> master there,
> > > because you can't issue another bus reset, as you have to.
> See also the
> > > code in hspb_selfid_complete() itself -- there's a FIXME I pointed out
> > > (which did make it into the code), where a bus reset is issued
> > for another
> > > reason; but it won't work.  Maybe the solution is to move the
> > > hpsb_selfid_complete() call to after the bus reset int is cleared in
> > > ohci1394.c; but I didn't want to muck with the code that much.
> > If you can
> > > do this, then I can put my patch into hpsb_selfid_complete, and
> > the FIXME
> > > should go away.
> >
> > Fair enough, but there's two points out of this:
> >
> > 1) You didn't explain much of this when you sent the patch. That
> > would have avoided the problem.
> >
> > 2) It still, in it's current state cannot be applied, since it doesn't
> > do anything for pcilynx.
> >
> > How about looking at where the bus reset is cleared, and putting in a
> > callback there to do all this sanity checking (including the one where
> > you placed teh FIXME).
> >
> > --
> > Debian     - http://www.debian.org/
> > Linux 1394 - http://www.linux1394.org/
> > Subversion - http://subversion.tigris.org/
> > Deqo       - http://www.deqo.com/

------=_NextPart_000_0010_01C2790C.8219C2D0
Content-Type: message/rfc822
Content-Transfer-Encoding: 7bit
Content-Disposition: attachment

To: "Kristian Hogsberg" <hogsberg@users.sourceforge.net>
Cc: <linux1394-devel@lists.sourceforge.net>
Subject: RE: video1394 patch
Date: Thu, 12 Sep 2002 13:10:03 -0700
MIME-Version: 1.0
X-Priority: 3 (Normal)
X-MSMail-Priority: Normal
X-Mailer: Microsoft Outlook IMO, Build 9.0.2416 (9.0.2910.0)
In-Reply-To: <m3elbz6mkg.fsf@localhost.localdomain>
Importance: Normal
X-MimeOLE: Produced By Microsoft MimeOLE V5.50.4910.0300
Content-Type: text/plain;
	charset="us-ascii"
Content-Transfer-Encoding: 7bit

> -----Original Message-----
> From: linux1394-devel-admin@lists.sourceforge.net
> [mailto:linux1394-devel-admin@lists.sourceforge.net]On Behalf Of
> Kristian Hogsberg
> Sent: Thursday, September 12, 2002 12:22 PM
> To: Kurt Konolige
> Cc: linux1394-devel@lists.sourceforge.net
> Subject: Re: video1394 patch
>
>
> "Kurt Konolige" <konolige@AI.SRI.COM> writes:
>
> > Folks, the current SVN version of video1394 crashes with a
> kernel seg fault
> > whenever alloc_dma_iso_ctx is called.  The appended patch fixes this
> > problem, which must have been introduced recently.  Please let me know
> > if/when it gets applied.
>
> Hi Kurt,
>
> Yes, I introduced the bug just recently when I cleaned up the iso
> context allocation code -- thanks for sending the patch.  I've just
> applied it with minor changes... why do you null-check the return
> value from PAGE_ALIGN()?  I didn't apply this part: it can't fail, it
> only rounds up the argument.  Btw, what application do you use with
> video1394?  I'ld like to be able to test my changes better.
>

I did the NULL check because the buffer size was being set to zero by your
bug, causing a vmalloc crash.  Wouldn't be needed unless the page logic is
wrong.

I use a particular application that's not freeware, so I don't have a
generally-distributable application to test video1394.  If you alert me when
you make a change, I can test it.

> > I haven't heard about adding the patch for making the host
> root: has this
> > been applied yet?
>
> No, but the recent patch you sent (I haven't read it in detail) looks
> good.  It's the right solution to the problem, but I was just
> wondering if it shouldn't be in the general subsystem instead of just
> the ohci driver.
>

It's actually part of the hpsb calls, if that's where the general subsystem
resides.  But there's a problem interfacing the necessary checks.  They
should go into hpsb_selfid_complete, which checks that everything is ok
after a bus reset.  Originally I put the check for IRM/CM there, but the
ohci code doesn't free up the bus reset interrupt until *after*
hpsb_selfid_complete returns, so you can't issue a bus reset from inside
this function and have it work.  BTW, I found out that the hpsb_reset_bus()
call already there doesn't work, and should be removed.

The correct fix would probably be to modify ohci so that when it calls
hpsb_selfid_complete, the latter can issue another bus request if it wants.
In this case, the current hpsb_reset_bus() call would be ok, and I could
fold in the new function I added, hpsb_check_cycle_master().

Finally, I don't implement the full spec on determining root, just enough to
get by for the usual case -- one host controller, no other CMC nodes.

> Kristian
>
>

Cheers --Kurt

------=_NextPart_000_0010_01C2790C.8219C2D0--




