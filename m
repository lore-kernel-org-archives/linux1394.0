From: Ben Collins <bcollins@debian.org>
Subject: Re: [PATCH][2.5] make sbp2 hotplug-aware
Message-ID: <20030220210912.GP3855@phunnypharm.org>
References: <20030216062841.GC1748@phunnypharm.org> <20030220011630.B10596@lst.de> <20030220003150.GD3855@phunnypharm.org> <20030220013623.A10813@lst.de> <20030220034154.GE3855@phunnypharm.org> <20030220174951.A17964@lst.de> <20030220165739.GI3855@phunnypharm.org> <20030220182204.A18421@lst.de> <20030220193255.GM3855@phunnypharm.org> <20030220214744.A20008@lst.de>
Mime-Version: 1.0
In-Reply-To: <20030220214744.A20008@lst.de>
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Thu Feb 20 13:11:02 2003
Content-Type: text/plain; charset=us-ascii
Content-Transfer-Encoding: 8bit
Content-Disposition: inline
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Christoph Hellwig <hch@lst.de>
Cc: linux1394-devel@lists.sourceforge.net

On Thu, Feb 20, 2003 at 09:47:44PM +0100, Christoph Hellwig wrote:
> > > I know.  You'll get a patch that exports the code used by
> > > scsi_remove_host in a way that it can be used for individual scsi
> > > devices.
> > > 
> > > Give me a little bit of time :)
> > 
> > Good deal, thanks!
> 
> How does the scsi_add_device/scsi_Remove_device interface in the
> following patch look to you?

Looks perfect. I'll give it a test tonight. Thanks!

-- 
Debian     - http://www.debian.org/
Linux 1394 - http://www.linux1394.org/
Subversion - http://subversion.tigris.org/
Deqo       - http://www.deqo.com/



