From: Ben Collins <bcollins@debian.org>
Subject: Re: [PATCH][2.5] make sbp2 hotplug-aware
Message-ID: <20030220193255.GM3855@phunnypharm.org>
References: <20030211104206.A21359@lst.de> <20030216062841.GC1748@phunnypharm.org> <20030220011630.B10596@lst.de> <20030220003150.GD3855@phunnypharm.org> <20030220013623.A10813@lst.de> <20030220034154.GE3855@phunnypharm.org> <20030220174951.A17964@lst.de> <20030220165739.GI3855@phunnypharm.org> <20030220182204.A18421@lst.de>
Mime-Version: 1.0
In-Reply-To: <20030220182204.A18421@lst.de>
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Thu Feb 20 11:35:02 2003
Content-Type: text/plain; charset=us-ascii
Content-Transfer-Encoding: 8bit
Content-Disposition: inline
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Christoph Hellwig <hch@lst.de>
Cc: linux1394-devel@lists.sourceforge.net

On Thu, Feb 20, 2003 at 06:22:04PM +0100, Christoph Hellwig wrote:
> On Thu, Feb 20, 2003 at 11:57:39AM -0500, Ben Collins wrote:
> > > well, scsi_Remove_hosty already walks through these.  Implement the
> > > slave_alloc / slave_configure / slave_destroy callback to manipulate
> > > your private data.
> > 
> > I still need a way to remove a device starting from sbp2 to the SCSI
> > layer. scsi_remove_host will remove them, but that's for when the entire
> > host goes away. What normally happens with SBP-2 is that a device is
> > disconnected and then I need to notify the SCSI layer that this has
> > happened. It would not even bother me if I used the slave_destroy
> > callback to do the rest of SBP-2's work after the SCSI layer was done
> > with it.
> 
> I know.  You'll get a patch that exports the code used by
> scsi_remove_host in a way that it can be used for individual scsi
> devices.
> 
> Give me a little bit of time :)

Good deal, thanks!

-- 
Debian     - http://www.debian.org/
Linux 1394 - http://www.linux1394.org/
Subversion - http://subversion.tigris.org/
Deqo       - http://www.deqo.com/



