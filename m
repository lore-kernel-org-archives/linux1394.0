From: Olaf Hering <olh@suse.de>
Subject: Re: sysfs block device path points to legacy
Message-ID: <20040106002733.GA16769@suse.de>
References: <20031206214631.GA8736@suse.de> <20031207011919.GD586@phunnypharm.org> <20040102162933.GA31417@suse.de> <20040105163622.GZ5570@phunnypharm.org>
Mime-Version: 1.0
In-Reply-To: <20040105163622.GZ5570@phunnypharm.org>
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Mon Jan  5 16:28:05 2004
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

I dont know how to solve it. There must be a way to get from sda to the
GUID. But I'm sure you cant just symlink the two nodes. No idea if there
is a sysfs related list to discuss it. usb-storage has probably the same issue.


-- 
USB is for mice, FireWire is for men!

sUse lINUX ag, nÜRNBERG



