Message-Id: <200210270211.g9R2BbvZ005245@hirsch.in-berlin.de>
From: Stefan Richter <stefanr@s5r6.in-berlin.de>
Subject: Re: RFC, patch: ignore "inactive" link
In-Reply-To: <20021027012116.GE1521@phunnypharm.org>
MIME-Version: 1.0
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Sat Oct 26 19:12:02 2002
Content-Type: TEXT/plain; charset=us-ascii
Content-Transfer-Encoding: 8bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: linux1394-devel@lists.sourceforge.net
Cc: bcollins@debian.org

On 26 Oct, Ben Collins wrote:
> Just do one if, like:

The double if was for additional notification, which is of course
redundant (gscanbus is the more convenient way to discover
link_inactive set to 0).

> Now, this might look ok, but it wont work as-is, I think. I recall that
> some of these sorts of nodes required a link-on from the host in order
> for them to really be active.

Maybe. But as reported in the posts I referenced in the previous
mail, some actually work without link-on but with Jozef Hatala's
patch. The Darwin kernel ignores 'link inactive', he read.

Only this kind of (buggy?) devices is addressed by the patch. It
could even be that the mentioned IDE enclosures contain all the
same bridge and firmware. At least three people at linux1394-user
have such devices (I do not).

For two of them the original hard-wired patch seems to solve it all:
http://sourceforge.net/mailarchive/forum.php?thread_id=960050&forum_id=5387

The third is able to login into a DVD-writer but he had still a
problem with burning in dummy mode (which may or may not be related
to bus power management, we will find it out):
http://sourceforge.net/mailarchive/forum.php?thread_id=1217045&forum_id=5387
-- 
Stefan Richter
-=====-=--=- =-=- ==-==
http://arcgraph.de/sr/




