From: Ben Collins <bcollins@debian.org>
Subject: Re: [PATCH 0/7] ieee1394 updates
Message-ID: <20051103225524.GA15620@swissdisk.com>
References: <435B7411.3080704@s5r6.in-berlin.de> <43668952.6010708@s5r6.in-berlin.de> <20051103234406.GB3062@conscoop.ottawa.on.ca>
Mime-Version: 1.0
In-Reply-To: <20051103234406.GB3062@conscoop.ottawa.on.ca>
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Thu Nov  3 16:04:22 2005
Content-Type: text/plain; charset=us-ascii
Content-Transfer-Encoding: 8bit
Content-Disposition: inline
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Jody McIntyre <scjody@modernduck.com>
Cc: Stefan Richter <stefanr@s5r6.in-berlin.de>, linux1394-devel@lists.sourceforge.net, Dan Dennedy <dan@dennedy.org>

On Thu, Nov 03, 2005 at 06:44:06PM -0500, Jody McIntyre wrote:
> On Mon, Oct 31, 2005 at 10:14:58PM +0100, Stefan Richter wrote:
> > Hi all,
> > 
> > if there are no objections, I will forward the following patches to akpm 
> > next weekend:
> > 
> > [PATCH 1/7] ieee1394: fix sbp2_command_orb_inuse locking
> > [PATCH 2/7] ieee1394: remove sbp2's TYPE_RBC and 10byte handling
> > [PATCH 3/7] ieee1394: remove sbp2's tracking of device type
> > [PATCH 4/7] ieee1394: partial whitespace cleanup
> > [PATCH 5/7] ieee1394: remove version strings
> > [PATCH 6/7] ieee1394: consolidate kmalloc and kzalloc
> > [PATCH 7/7] ieee1394: remove unused macros from dv1394 and video1394
> 
> I don't object to these patches.. we should really be doing this through
> git though.  I now have a tree setup that I can ask akpm to pull
> regularly, and I can put any future patches in there too, like I was
> doing previously with BK.
> 
> Does anyone object to me doing this?  Ben, you previously asked akpm to
> pull your tree but since you haven't done anything with it, I'd like to
> resume doing this.

I'll be honest, with my new job at Ubuntu, I'm finding it harder and
harder to keep things maintained with Linux1394. Not saying that I don't
want to now or in the future, but I'm doing a piss poor job at keeping up
with these patches right now.

Stefan, Jody, you guys please keep the flow of patches to akpm. Jody, if
that means he pulls from your git tree, that's fine.

Keep up the good work guys. All I ask is to be kept in the loop.

I will get the HCL back up this week. I had thought it was working, but
Dan brought to my attention that it is in fact still not working.

Dan, do you want to update the linux1394 website? I can't give you direct
access, but I can enable WebDAV for file modifications. Something should
be said about the move from SVN to Git. I think git is our best bet (I'm
using it for Ubuntu's kernel tree, and it's great). The kernel.org gitweb
interface can be linked to directly for web based access to changes.

-- 
Ubuntu     - http://www.ubuntu.com/
Debian     - http://www.debian.org/
Linux 1394 - http://www.linux1394.org/
SwissDisk  - http://www.swissdisk.com/



