Subject: Re: [Linux1394-cvslog] rev 810 - branches/linux-2.4
From: Steve Kinneberg <kinnebergsteve@acmsystems.com>
In-Reply-To: <20030301044041.GQ2896@phunnypharm.org>
References: <E18ow65-0003Ua-00@zachery.phunnypharm.org>
	<20030301021410.GN2896@phunnypharm.org> <20030228222539.A30048@morpheus> 
	<20030301044041.GQ2896@phunnypharm.org>
Message-Id: <1046718452.17412.22.camel@stevek>
Mime-Version: 1.0
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Mon Mar  3 11:10:37 2003
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Ben Collins <bcollins@debian.org>
Cc: Dan Maas <dmaas@maasdigital.com>, Linux1394dev <linux1394-devel@lists.sourceforge.net>

On Fri, 2003-02-28 at 20:40, Ben Collins wrote:
> > I am stuck with linux-2.4 branch for now, so I want it to be as
> > maintainable as possible. I'd like to back-port most of what works
> > from trunk to lessen the headaches of merging future patches.
> 
> As long as it is done in a clean way so as to make backporting fixes
> easy. Might aswell backport the rest of the gasp stuff to 2.4 aswell.

This might be a bigger change than what some people may be comfortable
with.  Below is a non-comprehensive list of stuff that would need to be
back ported from trunk to the 2.4 branch for generic GASP support that
is currently in trunk to work in the 2.4 branch properly.

csr.[ch]:
- add broadcast channel support
- add lock64 support

hosts.h:
- add reset types

ieee1394_transactions.c:
- add lock64 support
- add send_gasp

nodemgr.c:
- add some 1394a IRM functionality (irm_duties, etc.)

ohci1394.c:
- support reset types

While most of these changes are mainly additions, some changes, like
those to nodemgr.c and ohci1394.c, have a small affect on how code
operates for existing configurations.

If you still want a back port of all this stuff, I can probably do it
some time this week.


-- 
Steve Kinneberg
ACM Systems
3034 Gold Canal Drive
Rancho Cordova, CA  95670
Phone: (916) 463-7987
Email: kinnebergsteve@acmsystems.com




