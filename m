From: Olaf Hering <olh@suse.de>
Subject: Re: sysfs block device path points to legacy
Message-ID: <20040107202006.GF13114@suse.de>
References: <20031206214631.GA8736@suse.de> <20031207011919.GD586@phunnypharm.org> <20040102162933.GA31417@suse.de> <20040105163622.GZ5570@phunnypharm.org> <20040106002733.GA16769@suse.de> <20040107194647.GB13114@suse.de> <20040107190321.GM17280@phunnypharm.org> <20040107195438.GD13114@suse.de> <20040107191345.GN17280@phunnypharm.org>
Mime-Version: 1.0
In-Reply-To: <20040107191345.GN17280@phunnypharm.org>
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Wed Jan  7 12:21:01 2004
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: 8bit
Content-Disposition: inline
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Ben Collins <bcollins@debian.org>
Cc: linux1394-devel@lists.sourceforge.net

 On Wed, Jan 07, Ben Collins wrote:

> On Wed, Jan 07, 2004 at 08:54:38PM +0100, Olaf Hering wrote:
> >  On Wed, Jan 07, Ben Collins wrote:
> > 
> > > On Wed, Jan 07, 2004 at 08:46:47PM +0100, Olaf Hering wrote:
> > > >  On Tue, Jan 06, Olaf Hering wrote:
> > > > 
> > > > > > > The reason for this 'orphaned' scsi host is the second arg to
> > > > > > > scsi_add_host() in sbp2_add_host(). I havent look closer, but it seems
> > > > > > > that there is no clean way to get from the kernel block device name to
> > > > > > > the GUID.
> > > > > > 
> > > > > > Do you think we could use the unit-directory's device as the second arg?
> > > > 
> > > > The best way to solve it would be a scsi host for each drive. ide-scsi
> > > > does it as example.
> > > 
> > > I hate to do that. It's a big waste.
> > 
> > In what sense? Memory, speed? 
> 
> Accounting for each host, memory waste, and just the ugliness of having
> 8 hosts for 8 devices that are actually physically located on the same
> bus.
> 
> That's the way USB works, but I can't help but think that there is a
> better way.

Maybe a device symlink in sys/devices/platform/host0/0:0:1:0/? That
would be a change in the scsi layer.

-- 
USB is for mice, FireWire is for men!

sUse lINUX ag, nÜRNBERG



