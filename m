From: Ben Collins <bcollins@debian.org>
Subject: Re: [SVN-Commits] rev 1136 - trunk
Message-ID: <20040218005025.GM957@phunnypharm.org>
References: <E1AtCuG-00025M-CU@bristol.phunnypharm.org> <200402180018.i1I0IhDT011564@einhorn.in-berlin.de>
Mime-Version: 1.0
In-Reply-To: <200402180018.i1I0IhDT011564@einhorn.in-berlin.de>
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Tue Feb 17 17:09:02 2004
Content-Type: text/plain; charset=us-ascii
Content-Transfer-Encoding: 8bit
Content-Disposition: inline
List-Id: <linux1394-devel.lists.sf.net>
To: Stefan Richter <stefanr@s5r6.in-berlin.de>
Cc: linux1394-devel@lists.sf.net

On Wed, Feb 18, 2004 at 01:21:23AM +0100, Stefan Richter wrote:
> On 17 Feb, SVN User wrote:
> > +		/* Suspend any devices that are no longer connected */
> [...]
> > +			nodemgr_suspend_ne(ne);
> 
> The term 'suspend' is not so well fitting here IMO. Elsewhere in
> the kernel and the Linux OS as well as throughout the IEEE 1394
> spec, this term is usually associated with power management.
> Readers of the source might head for wrong directions.

Suspend is part of the driver model already. If the drivers implement
suspend, then what we are basically doing is suspending this single
device (you can suspend different portions of a system independently of
the rest).

This also gives the added advantage that allows drivers to be actually
supported in the softsusp model, in addition to normal hardware suspend.

The naming was intentional.

-- 
Debian     - http://www.debian.org/
Linux 1394 - http://www.linux1394.org/
Subversion - http://subversion.tigris.org/
WatchGuard - http://www.watchguard.com/

