From: Ben Collins <bcollins@debian.org>
Subject: Re: [PATCH 2.6.14-rc1 0/13] ieee1394: fixes and cleanups
Message-ID: <20050921015544.GC25668@swissdisk.com>
References: <200509172308.j8HN8ZcH030215@einhorn.in-berlin.de> <20050920213121.GB1114@conscoop.ottawa.on.ca>
Mime-Version: 1.0
In-Reply-To: <20050920213121.GB1114@conscoop.ottawa.on.ca>
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Tue Sep 20 20:03:39 2005
Content-Type: text/plain; charset=us-ascii
Content-Transfer-Encoding: 8bit
Content-Disposition: inline
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Jody McIntyre <scjody@steamballoon.com>
Cc: Stefan Richter <stefanr@s5r6.in-berlin.de>, linux1394-devel@lists.sourceforge.net, Dan Dennedy <dan@dennedy.org>

(trimmed cc list)

Right now, I'd just want them pushed to Linus and Andrew, since ETA on
getting linux1394.org back up is undetermined.

I'm in the middle of a move, so hopefully after that's done I can just get
a git repo setup on kernel.org for us to use. I'll control the main repo,
and just pull stuff from you guys (Jody, Stefan, Dan, and whoever else).

Andrew can pull directly from there.

FYI, linux1394.org has been offered a colo for free, but I'm not sure
what's taking so long to set it up. Only thing I can do is wait.

On Tue, Sep 20, 2005 at 05:31:21PM -0400, Jody McIntyre wrote:
> Stefan,
> 
> Do you have any strong feelings as to what we should do with these
> patches?  My practice has been to send them to akpm for testing in -mm,
> then to Linus after 2 weeks.  All the fixes are for fairly longstanding
> issues AFAICT, so probably not urgent enough to skip that.  In any case,
> they should be sent in by Ben or myself, to avoid confusing people :)
> 
> Ben,
> 
> You indicated that you want to handle merges like this from now on.  Is
> that still the case?
> 
> Jody
> 
> 
> -------------------------------------------------------
> SF.Net email is sponsored by:
> Tame your development challenges with Apache's Geronimo App Server. Download
> it for free - -and be entered to win a 42" plasma tv or your very own
> Sony(tm)PSP.  Click here to play: http://sourceforge.net/geronimo.php
> _______________________________________________
> mailing list linux1394-devel@lists.sourceforge.net
> https://lists.sourceforge.net/lists/listinfo/linux1394-devel

-- 
Ubuntu     - http://www.ubuntu.com/
Debian     - http://www.debian.org/
Linux 1394 - http://www.linux1394.org/
SwissDisk  - http://www.swissdisk.com/



