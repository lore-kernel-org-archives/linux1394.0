Subject: Re: [Linux1394-cvslog] rev 810 - branches/linux-2.4
From: Steve Kinneberg <kberg@pobox.com>
In-Reply-To: <20030301021410.GN2896@phunnypharm.org>
References: <E18ow65-0003Ua-00@zachery.phunnypharm.org>
	 <20030301021410.GN2896@phunnypharm.org>
Message-Id: <1046490223.1043.55.camel@titanium>
Mime-Version: 1.0
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Fri Feb 28 19:44:07 2003
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Ben Collins <bcollins@debian.org>
Cc: linux1394-devel@lists.sourceforge.net

On Fri, 2003-02-28 at 18:14, Ben Collins wrote:
> On Fri, Feb 28, 2003 at 08:47:29PM -0500, SVN User wrote:
> > Author: dmaas
> > Date: 2003-02-28 20:47:27 -0500 (Fri, 28 Feb 2003)
> > New Revision: 810
> > 
> > Modified:
> >    branches/linux-2.4/ieee1394.h
> >    branches/linux-2.4/ohci1394.c
> >    branches/linux-2.4/ohci1394.h
> > Log:
> > sync ohci1394 as much as possible with trunk
> 
> Are you sure this works? You merged over half of the GASP stuff that
> was in ohci1394 without the rest of what's in the ieee1394 layer. I
> don't see much of this merge that really is needed in 2.4.

In general, this should be OK.  It won't break the existing async
transmit.  The "GASP" changes to trunk/ohci1394 are really just support
for the more generic async stream transmit.  ohci1394 knows nothing
about GASP itself.  I can probably do a back-port of the GASP stuff and
eth1394 sometime next week if no one else gets to it first and there is
interest.


-- 
Steve Kinneberg <kberg@pobox.com>




