From: "Kurt Konolige" <konolige@AI.SRI.COM>
Subject: RE: Cycle master patch
Message-ID: <003401c27ea7$fde13bf0$2b416b82@ai.sri.com>
MIME-Version: 1.0
In-Reply-To: <1035771165.10590.58.camel@kino.dennedy.org>
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Mon Oct 28 09:40:03 2002
Content-Type: text/plain;
	charset="iso-8859-1"
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Dan Dennedy <dan@dennedy.org>
Cc: Ben Collins <bcollins@debian.org>, linux1394-devel <linux1394-devel@lists.sourceforge.net>

Dan, thanks for testing this.  I also did some work on the weekend, testing
the patch with the latest svn version.  Everything worked fine with multiple
cameras / plugging and unplugging.  Without the patch, root would frequently
not be a cycle-master; with the patch, it is.

I'm using an OHCI card, so I can't report experience with the pciLynx.

As for the libraw write problem, I noticed this too.  Rev 540 seems to be
the latest non-broken version that has a working async write with the
standard libraw 0.9.0.  Sometime after that, the Weihs branch was merged.
It seems to have affected the standard libraw write, which returns 0 (no
errors), but doesn't actually perform the write.  I downloaded Weihs'
patched libraw, and that did the trick with the current svn.  But, do we
want to have an ieee1394 module that's incompatible with libraw1394?  I can
see either updating libraw1394 with Weihs' patch (and perhaps linking it to
the current version of ieee1394), or fixing the current stack so that it
works with the standard libraw.

Cheers --Kurt

> -----Original Message-----
> From: linux1394-devel-admin@lists.sourceforge.net
> [mailto:linux1394-devel-admin@lists.sourceforge.net]On Behalf Of Dan
> Dennedy
> Sent: Sunday, October 27, 2002 6:13 PM
> To: Kurt Konolige
> Cc: Ben Collins; linux1394-devel
> Subject: RE: Cycle master patch
>
>
> On Wed, 2002-10-23 at 20:23, Kurt Konolige wrote:
> > I revised it and resent it.  The call to handle_selfid now
> comes after the
> > bus reset int is reset, and the hpsb call contains the cycle
> master check,
> > so pcilynx should find it if it calls the hpsb routines.
> >
> > Just for reference, I've attached the patch again.  I also took
> out the size
> > = 0 check in video1394, as unnecessary.
>
> I tested that patch, and it has improved things. I tested with my
> digital camera, which is the most picky type of device I have with
> respect to this issue. I applied the patch to Rev 530 (original ieee1394
> in kernel 2.4.19) because current Subversion is very broken for me. (As
> reported earlier, something with respect to async write is broken, and
> we need this in order to initialize the camera.)
>
> Using original, I was able to plug/unplug several devices a number of
> times and eventually kill cycle master on the bus when my non-CMC camera
> became root. After the patch, I was never able to kill cycle master on
> the bus, and the non-CMC camera never became root. I could reliably see
> "Valid cycle master found" in dmesg after each successful bus reset.
> Also, I no longer need to use attempt_root=1 when loading ohci1394.
>
> The only problems I had with either version I tested were bus reset
> related, which results in no nodes being reported available through
> raw1394.
>
>
>
>
> -------------------------------------------------------
> This SF.net email is sponsored by: ApacheCon, November 18-21 in
> Las Vegas (supported by COMDEX), the only Apache event to be
> fully supported by the ASF. http://www.apachecon.com
> _______________________________________________
> mailing list linux1394-devel@lists.sourceforge.net
> https://lists.sourceforge.net/lists/listinfo/linux1394-devel




