From: Ben Collins <bcollins@debian.org>
Subject: Re: sbp2 and opengfs
Message-ID: <20030924221645.GP718@phunnypharm.org>
References: <5.2.1.1.0.20030924195403.02ad2d90@box.ing.unibs.it> <200309242034.h8OKYTbg023669@hirsch.in-berlin.de>
Mime-Version: 1.0
In-Reply-To: <200309242034.h8OKYTbg023669@hirsch.in-berlin.de>
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Wed Sep 24 15:42:13 2003
Content-Type: text/plain; charset=us-ascii
Content-Transfer-Encoding: 8bit
Content-Disposition: inline
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Stefan Richter <stefanr@s5r6.in-berlin.de>
Cc: francesco.gringoli@box.ing.unibs.it, linux1394-devel@lists.sourceforge.net

On Wed, Sep 24, 2003 at 10:36:20PM +0200, Stefan Richter wrote:
> On 24 Sep, Francesco Gringoli wrote:
> > I read on the opengfs site that a reset-patch is needed
> > to compile opengfs for ieee1394. [...]
> > Does someone know what is it? I was not able to find
> > this patch anywhere. Where can I download it from?
> 
> http://cvs.sourceforge.net/viewcvs.py/opengfs/opengfs/kernel_patches/ieee1394/
> 
> This patch is 5 month old. I did not have a closer look into it,
> but its age suggests that parts of it may not work any more.

It is really old. It basically causes the scsi layer to block requests
during an ieee1394 reset. I doubt it will apply, but I am a little
curious about the need for it.

-- 
Debian     - http://www.debian.org/
Linux 1394 - http://www.linux1394.org/
Subversion - http://subversion.tigris.org/
WatchGuard - http://www.watchguard.com/



