From: Ben Collins <bcollins@debian.org>
Subject: Re: [PATCH][2.5] make sbp2 hotplug-aware
Message-ID: <20030220034154.GE3855@phunnypharm.org>
References: <20030211104206.A21359@lst.de> <20030216062841.GC1748@phunnypharm.org> <20030220011630.B10596@lst.de> <20030220003150.GD3855@phunnypharm.org> <20030220013623.A10813@lst.de>
Mime-Version: 1.0
In-Reply-To: <20030220013623.A10813@lst.de>
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Wed Feb 19 19:43:14 2003
Content-Type: text/plain; charset=us-ascii
Content-Transfer-Encoding: 8bit
Content-Disposition: inline
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Christoph Hellwig <hch@lst.de>
Cc: linux1394-devel@lists.sourceforge.net

On Thu, Feb 20, 2003 at 01:36:23AM +0100, Christoph Hellwig wrote:
> On Wed, Feb 19, 2003 at 07:31:50PM -0500, Ben Collins wrote:
> > BTW, I've redone a lot of what you sent in the patch to clean up sbp2
> > more. Getting this device stuff working would put the nail in the coffin
> > though. Let me know what interface I can use, send a patch for the scsi
> > layer or whatever, and I'll give it a quick test.
> 
> I'll hack something up if you send me the current version of sbp2
> (e.g. as patch against 2.5.62)

You said you couldn't test this, right?

What I was really looking for was something like this (serious psuedo):

sbp2_probe()
{
	...

	/* Allocate a base Scsi_Device structure, with additional space
	 * for our local data. There's already a function like this but
	 * it may need to be exposed */
	Scsi_Device sdev = scsi_alloc_device(sizeof(sbp2_scsi_dev_local_data));

	sbp2_scsi_dev_local_data *sdev_data = &sdev->devdata;

	/* Setup our local data */
	...

	/* Register the new device. Basically sets the scsi mid-layer
	 * data and assigns the bus/target to the device as part of the
	 * scsi_host. It then probes for lun's if appropriate and scans
	 * the device. Can return error */
	scsi_register_device(sdev, scsi_host, bus, target);

	...
}


This would atleast cleanup sbp2 since I wouldn't have to have a list and
a limit on the number of scsi devices attached to a single 1394 host.
For removal, I could easily go through scsi_host->my_devices and call a
scsi_unregister_device()/scsi_free_device() pair to get rid of it.

-- 
Debian     - http://www.debian.org/
Linux 1394 - http://www.linux1394.org/
Subversion - http://subversion.tigris.org/
Deqo       - http://www.deqo.com/



