From: Ben Collins <bcollins@debian.org>
Subject: Re: [PATCH][2.5] make sbp2 hotplug-aware
Message-ID: <20030220003150.GD3855@phunnypharm.org>
References: <20030211104206.A21359@lst.de> <20030216062841.GC1748@phunnypharm.org> <20030220011630.B10596@lst.de>
Mime-Version: 1.0
In-Reply-To: <20030220011630.B10596@lst.de>
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Wed Feb 19 16:33:07 2003
Content-Type: text/plain; charset=us-ascii
Content-Transfer-Encoding: 8bit
Content-Disposition: inline
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Christoph Hellwig <hch@lst.de>
Cc: jamesg@filanet.com, linux1394-devel@lists.sourceforge.net

On Thu, Feb 20, 2003 at 01:16:30AM +0100, Christoph Hellwig wrote:
> On Sun, Feb 16, 2003 at 01:28:41AM -0500, Ben Collins wrote:
> > FYI, I just did an initial test of this patch and it did not succeed in
> > adding any of the drives to the scsi layer. It only registered the
> > driver (no hosts). Haven't looked into yet (will do tomorrow), but
> > figured you'd want to know the status of the patch.
> 
> Trying to dig through the code again and trying to understand your
> comment..
> 
> I.e. you get a scsi host registered but not any scsi device attached to
> it?  Unless I understand the code even less than I though this is the
> behaviour that was present before my patch and I didn't intend to change
> it.  In Linux 2.5 we could probably implement that behaviour using the
> new scsi_add_single_device() / scsi_remove_single_device() or maybe
> code that is derived from them, but I think that shouldn't be mixed
> up with this patch that only fixes the hotplug behaviour for the
> hosts.

I've never had to use the /proc interface to add/remove devices. It's
always worked from the sbp2 driver detecting it.

I think the scsi_add_single_device/scsi_remove_single_device would be
the best way to go. I am thinking about switching sbp2 to use the 1394
BUS/ID (0-1023 for the bus, 0-63 for the ID) as the SCSI bus/target.
Would allow us to map directly between the two.

BTW, I've redone a lot of what you sent in the patch to clean up sbp2
more. Getting this device stuff working would put the nail in the coffin
though. Let me know what interface I can use, send a patch for the scsi
layer or whatever, and I'll give it a quick test.

-- 
Debian     - http://www.debian.org/
Linux 1394 - http://www.linux1394.org/
Subversion - http://subversion.tigris.org/
Deqo       - http://www.deqo.com/



