From: "Kurt Konolige" <konolige@AI.SRI.COM>
Subject: RE: Cycle master patch
Message-ID: <003f01c27ebd$cc18eee0$2b416b82@ai.sri.com>
MIME-Version: 1.0
In-Reply-To: <1035834191.31170.65.camel@kino.dennedy.org>
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Mon Oct 28 12:17:05 2002
Content-Type: text/plain;
	charset="iso-8859-1"
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Dan Dennedy <dan@dennedy.org>
Cc: Ben Collins <bcollins@debian.org>, linux1394-devel <linux1394-devel@lists.sourceforge.net>

Dan, I used the tar archive of libraw1394 from Manfred's site, dated Sept 14
2002 (patched libraw1394).  I assume this is libraw1394 0.9 with his patches
applied, as per your #1.  This version worked for async write, whereas
libraw1394 0.9 didn't.  But, I don't know about the other versions you're
referring to.

Cheers --Kurt

> -----Original Message-----
> From: Dan Dennedy [mailto:dan@dennedy.org]
> Sent: Monday, October 28, 2002 11:43 AM
> To: Kurt Konolige
> Cc: Ben Collins; linux1394-devel
> Subject: RE: Cycle master patch
>
>
> On Mon, 2002-10-28 at 12:32, Kurt Konolige wrote:
> >
> > As for the libraw write problem, I noticed this too.  Rev 540
> seems to be
> > the latest non-broken version that has a working async write with the
> > standard libraw 0.9.0.  Sometime after that, the Weihs branch
> was merged.
> > It seems to have affected the standard libraw write, which returns 0 (no
> > errors), but doesn't actually perform the write.  I downloaded Weihs'
> > patched libraw, and that did the trick with the current svn.  But, do we
> > want to have an ieee1394 module that's incompatible with
> libraw1394?  I can
> > see either updating libraw1394 with Weihs' patch (and perhaps
> linking it to
> > the current version of ieee1394), or fixing the current stack so that it
> > works with the standard libraw.
>
> Which version of Weihs' patched libraw1394 are you using?
> 1. A patch from Weihs' site applied to libraw1394 0.9.0
> 2. The weihs-branch from libraw1394 CVS
> 3. The old weihs branch from svn
> 4. The current svn version of libraw1394 where I merged in the branch
>
> 1, 2, and 3 should be the same as I applied the patches and committed
> them to a CVS branch, which was eventually transferred to svn. I have
> unsuccessfully tested both 2. and 4. against the current linux1394 svn.
>
> As you can tell by now, Weihs' stuff has been merged both into both
> linux1394 and libraw1394 repositories. However, I think we do need to be
> concerned about backwards compatibility of libraw1394 0.9 as it has
> achieved a lot of user penetration.
>
>




