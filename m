From: Ben Collins <bcollins@debian.org>
Subject: Re: [PATCH][2.5] make sbp2 hotplug-aware
Message-ID: <20030221222718.GZ3855@phunnypharm.org>
References: <20030220003150.GD3855@phunnypharm.org> <20030220013623.A10813@lst.de> <20030220034154.GE3855@phunnypharm.org> <20030220174951.A17964@lst.de> <20030220165739.GI3855@phunnypharm.org> <20030220182204.A18421@lst.de> <20030220193255.GM3855@phunnypharm.org> <20030220214744.A20008@lst.de> <20030221170956.GW3855@phunnypharm.org> <20030221181336.A28191@lst.de>
Mime-Version: 1.0
In-Reply-To: <20030221181336.A28191@lst.de>
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Fri Feb 21 14:29:08 2003
Content-Type: text/plain; charset=us-ascii
Content-Transfer-Encoding: 8bit
Content-Disposition: inline
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Christoph Hellwig <hch@lst.de>
Cc: linux1394-devel@lists.sourceforge.net

On Fri, Feb 21, 2003 at 06:13:36PM +0100, Christoph Hellwig wrote:
> On Fri, Feb 21, 2003 at 12:09:56PM -0500, Ben Collins wrote:
> > Can I expect this interface in 2.5.63?
> 
> I'll send a set of patches implementing it to James ASAP, let's see
> whether it will make 2.5.63.

Do you mean James the sbp2 maintainer? If so, don't worry about that, I
have the sbp2 portion ready and will commit it soon. I just need the
scsi layer side in the kernel tree so that I can sync the changes to
Linus.

-- 
Debian     - http://www.debian.org/
Linux 1394 - http://www.linux1394.org/
Subversion - http://subversion.tigris.org/
Deqo       - http://www.deqo.com/



