Subject: Re: [SVN-Commits] rev 941 - trunk branches/linux-2.4
From: Steve Kinneberg <kinnebergsteve@acmsystems.com>
In-Reply-To: <20030528224459.GV4123@phunnypharm.org>
References: <E19L9Xz-0006jm-00@bristol.phunnypharm.org>
	<20030528223516.GU4123@phunnypharm.org> <1054164750.1229.87.camel@stevek> 
	<20030528224459.GV4123@phunnypharm.org>
Message-Id: <1054166192.1229.126.camel@stevek>
Mime-Version: 1.0
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Wed May 28 16:57:03 2003
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Ben Collins <bcollins@debian.org>
Cc: linux1394-devel@lists.sourceforge.net

On Wed, 2003-05-28 at 15:45, Ben Collins wrote:
> On Wed, May 28, 2003 at 04:32:26PM -0700, Steve Kinneberg wrote:
> > If they are not generic, then why are they in ieee1394_core.[ch]?  If
> > sbp2 needs other values shouldn't they be defined in sbp2.[ch]?
> > 
> > I'll back out the change, but I'd also like to understand what is going
> > on with table as it appears to be intended for generic use.
> 
> > > The name of the static should probably be changed and put back in sbp2.h
> > > (my mistake), but the values are correct.
> 
> 
> I already said they shouldn't be. But changing them without checking out
> who was using them and how was not the best thing.
> 
> If you want to correct it, please just move it to sbp2.c and rename it
> (and the sbp2 users) to sbp2_speed_to_maxrec. And also fix the values
> like you did for > S400. Those did seem wrong.

I backed the change out for now.  Admittedly, I do not have access to
the SBP2 spec, nor have I played with the SBP2 code, but it looked to me
like the SBP2 code was trying to determine the max packet size it can
handle when communicating with a remote 1394 node.  I just figured that
things happened to work with the values in that table because those
values would get computed to payload sizes that are half what the 1394
bus could handle.

If sbp2.c needs values for its max_rec that are just one off from what
the 1394 spec defines, wouldn't it make more sense from a maintenance
standpoint to use a single table and various drivers compute their own
values from that table?

-- 
Steve Kinneberg
ACM Systems
3034 Gold Canal Drive
Rancho Cordova, CA  95670
Phone: (916) 463-7987
Email: kinnebergsteve at acmsystems dot com




