From: Ben Collins <bcollins@debian.org>
Subject: Re: [SVN-Commits] rev 941 - trunk branches/linux-2.4
Message-ID: <20030528224459.GV4123@phunnypharm.org>
References: <E19L9Xz-0006jm-00@bristol.phunnypharm.org> <20030528223516.GU4123@phunnypharm.org> <1054164750.1229.87.camel@stevek>
Mime-Version: 1.0
In-Reply-To: <1054164750.1229.87.camel@stevek>
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Wed May 28 16:39:01 2003
Content-Type: text/plain; charset=us-ascii
Content-Transfer-Encoding: 8bit
Content-Disposition: inline
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Steve Kinneberg <kberg@linux1394.org>
Cc: linux1394-devel@lists.sourceforge.net

On Wed, May 28, 2003 at 04:32:26PM -0700, Steve Kinneberg wrote:
> If they are not generic, then why are they in ieee1394_core.[ch]?  If
> sbp2 needs other values shouldn't they be defined in sbp2.[ch]?
> 
> I'll back out the change, but I'd also like to understand what is going
> on with table as it appears to be intended for generic use.

> > The name of the static should probably be changed and put back in sbp2.h
> > (my mistake), but the values are correct.


I already said they shouldn't be. But changing them without checking out
who was using them and how was not the best thing.

If you want to correct it, please just move it to sbp2.c and rename it
(and the sbp2 users) to sbp2_speed_to_maxrec. And also fix the values
like you did for > S400. Those did seem wrong.

-- 
Debian     - http://www.debian.org/
Linux 1394 - http://www.linux1394.org/
Subversion - http://subversion.tigris.org/
Deqo       - http://www.deqo.com/



