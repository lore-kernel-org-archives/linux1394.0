From: Ben Collins <bcollins@debian.org>
Subject: Re: [PATCH][2.5] make sbp2 hotplug-aware
Message-ID: <20030221170956.GW3855@phunnypharm.org>
References: <20030216062841.GC1748@phunnypharm.org> <20030220011630.B10596@lst.de> <20030220003150.GD3855@phunnypharm.org> <20030220013623.A10813@lst.de> <20030220034154.GE3855@phunnypharm.org> <20030220174951.A17964@lst.de> <20030220165739.GI3855@phunnypharm.org> <20030220182204.A18421@lst.de> <20030220193255.GM3855@phunnypharm.org> <20030220214744.A20008@lst.de>
Mime-Version: 1.0
In-Reply-To: <20030220214744.A20008@lst.de>
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Fri Feb 21 09:12:13 2003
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

scsi1 : SCSI emulation for for IEEE-1394 Storage Devices
ieee1394: sbp2: Logged into SBP-2 device
ieee1394: sbp2: Node[00:1023]: Max speed [S400] - Max payload [2048]
  Vendor: FireWire  Model:  1394 Disk Drive  Rev:
  Type:   Direct-Access                      ANSI SCSI revision: 02
SCSI device sdb: 90069840 512-byte hdwr sectors (46116 MB)
sdb: cache data unavailable
sdb: assuming drive cache: write through
 /dev/scsi/host1/bus0/target0/lun0: p1
Attached scsi disk sdb at scsi1, channel 0, id 0, lun 0

Looks perfect :)

Can I expect this interface in 2.5.63?

-- 
Debian     - http://www.debian.org/
Linux 1394 - http://www.linux1394.org/
Subversion - http://subversion.tigris.org/
Deqo       - http://www.deqo.com/



