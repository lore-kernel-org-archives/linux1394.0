From: Ben Collins <bcollins@debian.org>
Subject: Re: status of 1394 in 2.5
Message-ID: <20021211150255.GI563@hopper.phunnypharm.org>
References: <23326.1039604606@www47.gmx.net> <20021211140301.GG563@hopper.phunnypharm.org> <xltd6o8ehgp.fsf@shookay.newview.com>
Mime-Version: 1.0
In-Reply-To: <xltd6o8ehgp.fsf@shookay.newview.com>
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Wed Dec 11 07:05:07 2002
Content-Type: text/plain; charset=us-ascii
Content-Transfer-Encoding: 8bit
Content-Disposition: inline
List-Id: <linux1394-devel.lists.sourceforge.net>
To: netopml@newview.com
Cc: linux1394-devel@lists.sourceforge.net

On Wed, Dec 11, 2002 at 09:52:06AM -0500, netopml@newview.com wrote:
> bcollins@debian.org (Ben Collins) writes:
> > It's been awhile since 2.5 was last synced. I just pushed changes
> > against 2.5.51 that I hope will be accepted.
> > 
> > Bleeding edge is always in the SVN repo though. All development
> > takes place there and things get tested there before being sent off to
> > the main stream kernels.
> 
> Ok, I was going to report a bug in 2.4.20 but I'm going to try the bleding
> edge first. BTW, would it be doable to fix the nightly tarball?

There is no nightly tarball. It isn't broken.

What is broken is viewcvs, and I am working on that. No ETA on it being
fixed though. Use wget recursive on http://svn.linux1394.org/ieee1394/trunk
if you want.

-- 
Debian     - http://www.debian.org/
Linux 1394 - http://www.linux1394.org/
Subversion - http://subversion.tigris.org/
Deqo       - http://www.deqo.com/



