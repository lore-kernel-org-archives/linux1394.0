From: Ben Collins <bcollins@debian.org>
Subject: Re: [Linux1394-cvslog] rev 640 - trunk
Message-ID: <20021022222319.GE536@phunnypharm.org>
References: <E183zQR-0004yq-00@zachery.phunnypharm.org> <200210221948.g9MJmdSE029379@hirsch.in-berlin.de> <20021022203130.GB536@phunnypharm.org> <m3iszu86p2.fsf@DK300KRH.bang-olufsen.dk>
Mime-Version: 1.0
In-Reply-To: <m3iszu86p2.fsf@DK300KRH.bang-olufsen.dk>
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Tue Oct 22 15:24:03 2002
Content-Type: text/plain; charset=us-ascii
Content-Transfer-Encoding: 8bit
Content-Disposition: inline
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Kristian Hogsberg <hogsberg@users.sourceforge.net>
Cc: Stefan Richter <stefanr@s5r6.in-berlin.de>, linux1394-devel@lists.sourceforge.net

On Wed, Oct 23, 2002 at 12:11:37AM +0200, Kristian Hogsberg wrote:
> Ben Collins <bcollins@debian.org> writes:
> 
> > On Tue, Oct 22, 2002 at 09:51:35PM +0200, Stefan Richter wrote:
> > > On 22 Oct, SVN User wrote:
> > > > Author: bencollins
> > > > Date: 2002-10-22 09:50:27 -0400 (Tue, 22 Oct 2002)
> > > > New Revision: 640
> > > > 
> > > > Modified:
> > > >    trunk/nodemgr.c
> > > > Log:
> > > > Call kmalloc with ATOMIC in addhost. Everywhere in knodemgrd can use
> > > > GFP_KERNEL though.
> > > 
> > > Would this be valid for sbp2.c / sbp2_add_host(), too?
> > 
> > I believe so. Just took are of all of them...
> 
> Why is this necessary?  Add host runs in process context.

Because of a kernel warning someone posted earlier. Baffles me too, but
I'd rather get rid of the warnings somehow so that we don't have users
sending in reports. Looks like the result of preempt being enabled
though.

-- 
Debian     - http://www.debian.org/
Linux 1394 - http://www.linux1394.org/
Subversion - http://subversion.tigris.org/
Deqo       - http://www.deqo.com/



