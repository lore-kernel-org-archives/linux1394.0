Subject: Re: [SVN-Commits] rev 941 - trunk branches/linux-2.4
From: Steve Kinneberg <kberg@linux1394.org>
In-Reply-To: <20030528223516.GU4123@phunnypharm.org>
References: <E19L9Xz-0006jm-00@bristol.phunnypharm.org> 
	<20030528223516.GU4123@phunnypharm.org>
Message-Id: <1054164750.1229.87.camel@stevek>
Mime-Version: 1.0
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Wed May 28 16:34:06 2003
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Ben Collins <bcollins@debian.org>
Cc: linux1394-devel@lists.sourceforge.net

If they are not generic, then why are they in ieee1394_core.[ch]?  If
sbp2 needs other values shouldn't they be defined in sbp2.[ch]?

I'll back out the change, but I'd also like to understand what is going
on with table as it appears to be intended for generic use.

On Wed, 2003-05-28 at 15:35, Ben Collins wrote:
> On Wed, May 28, 2003 at 06:37:27PM -0400, SVN User wrote:
> > Author: kberg
> > Date: 2003-05-28 18:37:25 -0400 (Wed, 28 May 2003)
> > New Revision: 941
> 
> Revert this asap. Those values are used by sbp2 for maxrec-to-speed, not
> generic ieee1394 conversions.
> 
> The name of the static should probably be changed and put back in sbp2.h
> (my mistake), but the values are correct.
> 
> -- 
> Debian     - http://www.debian.org/
> Linux 1394 - http://www.linux1394.org/
> Subversion - http://subversion.tigris.org/
> Deqo       - http://www.deqo.com/





