From: Manish Singh <manish.singh@oracle.com>
Subject: Re: sbp2 and opengfs
Message-ID: <20030925064818.GA9778@ca-server1.us.oracle.com>
Reply-To: Manish Singh <manish.singh@oracle.com>
References: <5.2.1.1.0.20030924195403.02ad2d90@box.ing.unibs.it> <200309242034.h8OKYTbg023669@hirsch.in-berlin.de> <20030924221645.GP718@phunnypharm.org>
Mime-Version: 1.0
In-Reply-To: <20030924221645.GP718@phunnypharm.org>
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Wed Sep 24 23:50:03 2003
Content-Type: text/plain; charset=us-ascii
Content-Transfer-Encoding: 8bit
Content-Disposition: inline
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Ben Collins <bcollins@debian.org>
Cc: Stefan Richter <stefanr@s5r6.in-berlin.de>, francesco.gringoli@box.ing.unibs.it, linux1394-devel@lists.sourceforge.net

On Wed, Sep 24, 2003 at 06:16:45PM -0400, Ben Collins wrote:
> On Wed, Sep 24, 2003 at 10:36:20PM +0200, Stefan Richter wrote:
> > On 24 Sep, Francesco Gringoli wrote:
> > > I read on the opengfs site that a reset-patch is needed
> > > to compile opengfs for ieee1394. [...]
> > > Does someone know what is it? I was not able to find
> > > this patch anywhere. Where can I download it from?
> > 
> > http://cvs.sourceforge.net/viewcvs.py/opengfs/opengfs/kernel_patches/ieee1394/
> > 
> > This patch is 5 month old. I did not have a closer look into it,
> > but its age suggests that parts of it may not work any more.
> 
> It is really old. It basically causes the scsi layer to block requests
> during an ieee1394 reset. I doubt it will apply, but I am a little
> curious about the need for it.

This looks like my old patch. I keep a recent version that tracks the
current linux-2.4 code for the firewire clustering kernels on oss.oracle.com.
It solves the problem of the scsi layer bailing out with I/O errors during
a bus reset. The sbp2 driver resturns DID_BUSY, and the scsi layer craps
out to userspace after 5 of those. The block/unblock has the scsi code
queue the requests till they can be completed.

We discussed it on this list a few months ago, and came to the conclusion
that it's not completely correct, since it doesn't really do the right thing
for multiple hosts. It's not really possible to do it properly the way
2.4's scsi stuff is written. 2.6 might have a way to solve it, but I haven't
had a chance to look at recent 2.6 stuff yet.

-Manish



