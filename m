From: Olaf Hering <olh@suse.de>
Subject: Re: sysfs block device path points to legacy
Message-ID: <20040129142852.GA6647@suse.de>
References: <20031206214631.GA8736@suse.de> <20031207011919.GD586@phunnypharm.org> <20040102162933.GA31417@suse.de> <20040105163622.GZ5570@phunnypharm.org>
Mime-Version: 1.0
In-Reply-To: <20040105163622.GZ5570@phunnypharm.org>
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Fri Jan 30 16:59:21 2004
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: 8bit
Content-Disposition: inline
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Ben Collins <bcollins@debian.org>
Cc: linux1394-devel@lists.sourceforge.net

 On Mon, Jan 05, Ben Collins wrote:

> On Fri, Jan 02, 2004 at 05:29:33PM +0100, Olaf Hering wrote:
> >  On Sat, Dec 06, Ben Collins wrote:
> > 
> > > On Sat, Dec 06, 2003 at 10:46:31PM +0100, Olaf Hering wrote:
> > > > Hello,
> > > > 
> > > > should the sbp2 device symlink point to the real pci device instead of legacy?
> > > > Using the svn repo doesnt change that.
> > > 
> > > All I do is make the pci device the ohci1394's parent (pdev->dev). Not
> > > really sure what it causes it to look this way, but that seems to be
> > > beyond my control.
> > 
> > The reason for this 'orphaned' scsi host is the second arg to
> > scsi_add_host() in sbp2_add_host(). I havent look closer, but it seems
> > that there is no clean way to get from the kernel block device name to
> > the GUID.
> 
> Do you think we could use the unit-directory's device as the second arg?

There is DEVICE_ATTR(). You can put your own stuff into the device/
directory. see drivers/s390/scsi/zfcp_scsi.c as an example. we would
proably only need the 'ieee1394_guid' file.

-- 
USB is for mice, FireWire is for men!

sUse lINUX ag, nÜRNBERG



