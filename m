From: Ben Collins <bcollins@debian.org>
Subject: Re: hang on everything past 2.4.20
Message-ID: <20040304214927.GY1078@phunnypharm.org>
References: <1078351274.1656.13.camel@eclerk.csail.mit.edu> <200403042102.i24L2jc1017874@einhorn.in-berlin.de>
Mime-Version: 1.0
In-Reply-To: <200403042102.i24L2jc1017874@einhorn.in-berlin.de>
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Thu Mar  4 14:13:03 2004
Content-Type: text/plain; charset=us-ascii
Content-Transfer-Encoding: 8bit
Content-Disposition: inline
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Stefan Richter <stefanr@s5r6.in-berlin.de>
Cc: jwolfe@graphics.csail.mit.edu, linux1394-devel@lists.sourceforge.net

On Thu, Mar 04, 2004 at 10:05:21PM +0100, Stefan Richter wrote:
> On  3 Mar, Jonathan Wolfe wrote:
> > r809 causes what looks to be the same hang that I've experienced, and it
> > happened when I tried to switch modes in Coriander (I'm running 0.99 and
> > using the raw1394 mode, by the way).
> > 
> > This rev was: "merge the rawiso implementation from trunk ohci1394.c". 
> 
> Does this rawiso merge require updates of the userspace (libs)?

Even if it did, it shouldn't hang the computer.

-- 
Debian     - http://www.debian.org/
Linux 1394 - http://www.linux1394.org/
Subversion - http://subversion.tigris.org/
WatchGuard - http://www.watchguard.com/



