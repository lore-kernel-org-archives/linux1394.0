From: Christoph Hellwig <hch@lst.de>
Subject: Re: [PATCH][2.5] make sbp2 hotplug-aware
Message-ID: <20030220174951.A17964@lst.de>
References: <20030211104206.A21359@lst.de> <20030216062841.GC1748@phunnypharm.org> <20030220011630.B10596@lst.de> <20030220003150.GD3855@phunnypharm.org> <20030220013623.A10813@lst.de> <20030220034154.GE3855@phunnypharm.org>
Mime-Version: 1.0
In-Reply-To: <20030220034154.GE3855@phunnypharm.org>; from bcollins@debian.org on Wed, Feb 19, 2003 at 10:41:55PM -0500
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Thu Feb 20 08:51:06 2003
Content-Type: text/plain; charset=us-ascii
Content-Transfer-Encoding: 8bit
Content-Disposition: inline
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Ben Collins <bcollins@debian.org>
Cc: linux1394-devel@lists.sourceforge.net

On Wed, Feb 19, 2003 at 10:41:55PM -0500, Ben Collins wrote:
> You said you couldn't test this, right?

Right.  It still means I can create patches and do testcompiles..

> What I was really looking for was something like this (serious psuedo):
> 
> sbp2_probe()
> {
> 	...
> 
> 	/* Allocate a base Scsi_Device structure, with additional space
> 	 * for our local data. There's already a function like this but
> 	 * it may need to be exposed */
> 	Scsi_Device sdev = scsi_alloc_device(sizeof(sbp2_scsi_dev_local_data));

There is scsi_alloc_sdev(), but it will not allocate additional space
for you (stuff your own pointer into ->hostdata if you want to), and
I don't plan to export it..

> 	sbp2_scsi_dev_local_data *sdev_data = &sdev->devdata;
> 
> 	/* Setup our local data */
> 	...
> 
> 	/* Register the new device. Basically sets the scsi mid-layer
> 	 * data and assigns the bus/target to the device as part of the
> 	 * scsi_host. It then probes for lun's if appropriate and scans
> 	 * the device. Can return error */
> 	scsi_register_device(sdev, scsi_host, bus, target);

It looks to me you really want something like scsi_probe_and_add_lun
exported to modules, right?

> This would atleast cleanup sbp2 since I wouldn't have to have a list and
> a limit on the number of scsi devices attached to a single 1394 host.
> For removal, I could easily go through scsi_host->my_devices and call a
> scsi_unregister_device()/scsi_free_device() pair to get rid of it.

well, scsi_Remove_hosty already walks through these.  Implement the
slave_alloc / slave_configure / slave_destroy callback to manipulate
your private data.




