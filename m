Subject: RE: Cycle master patch
From: Dan Dennedy <dan@dennedy.org>
In-Reply-To: <003401c27ea7$fde13bf0$2b416b82@ai.sri.com>
References: <003401c27ea7$fde13bf0$2b416b82@ai.sri.com>
Message-Id: <1035834191.31170.65.camel@kino.dennedy.org>
Mime-Version: 1.0
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Mon Oct 28 11:50:02 2002
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Kurt Konolige <konolige@AI.SRI.COM>
Cc: Ben Collins <bcollins@debian.org>, linux1394-devel <linux1394-devel@lists.sourceforge.net>

On Mon, 2002-10-28 at 12:32, Kurt Konolige wrote:
> 
> As for the libraw write problem, I noticed this too.  Rev 540 seems to be
> the latest non-broken version that has a working async write with the
> standard libraw 0.9.0.  Sometime after that, the Weihs branch was merged.
> It seems to have affected the standard libraw write, which returns 0 (no
> errors), but doesn't actually perform the write.  I downloaded Weihs'
> patched libraw, and that did the trick with the current svn.  But, do we
> want to have an ieee1394 module that's incompatible with libraw1394?  I can
> see either updating libraw1394 with Weihs' patch (and perhaps linking it to
> the current version of ieee1394), or fixing the current stack so that it
> works with the standard libraw.

Which version of Weihs' patched libraw1394 are you using?
1. A patch from Weihs' site applied to libraw1394 0.9.0
2. The weihs-branch from libraw1394 CVS
3. The old weihs branch from svn
4. The current svn version of libraw1394 where I merged in the branch

1, 2, and 3 should be the same as I applied the patches and committed
them to a CVS branch, which was eventually transferred to svn. I have
unsuccessfully tested both 2. and 4. against the current linux1394 svn.

As you can tell by now, Weihs' stuff has been merged both into both
linux1394 and libraw1394 repositories. However, I think we do need to be
concerned about backwards compatibility of libraw1394 0.9 as it has
achieved a lot of user penetration.





