Subject: Re: [Linux1394-cvslog] rev 640 - trunk
References: <E183zQR-0004yq-00@zachery.phunnypharm.org>
	<200210221948.g9MJmdSE029379@hirsch.in-berlin.de>
	<20021022203130.GB536@phunnypharm.org>
From: Kristian Hogsberg <hogsberg@users.sourceforge.net>
In-Reply-To: <20021022203130.GB536@phunnypharm.org>
Message-ID: <m3iszu86p2.fsf@DK300KRH.bang-olufsen.dk>
MIME-Version: 1.0
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Tue Oct 22 15:12:02 2002
Content-Type: text/plain; charset=us-ascii
Content-Transfer-Encoding: 8bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Ben Collins <bcollins@debian.org>
Cc: Stefan Richter <stefanr@s5r6.in-berlin.de>, linux1394-devel@lists.sourceforge.net

Ben Collins <bcollins@debian.org> writes:

> On Tue, Oct 22, 2002 at 09:51:35PM +0200, Stefan Richter wrote:
> > On 22 Oct, SVN User wrote:
> > > Author: bencollins
> > > Date: 2002-10-22 09:50:27 -0400 (Tue, 22 Oct 2002)
> > > New Revision: 640
> > > 
> > > Modified:
> > >    trunk/nodemgr.c
> > > Log:
> > > Call kmalloc with ATOMIC in addhost. Everywhere in knodemgrd can use
> > > GFP_KERNEL though.
> > 
> > Would this be valid for sbp2.c / sbp2_add_host(), too?
> 
> I believe so. Just took are of all of them...

Why is this necessary?  Add host runs in process context.

Kristian




