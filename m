From: Olaf Hering <olh@suse.de>
Subject: Re: sysfs block device path points to legacy
Message-ID: <20040107194647.GB13114@suse.de>
References: <20031206214631.GA8736@suse.de> <20031207011919.GD586@phunnypharm.org> <20040102162933.GA31417@suse.de> <20040105163622.GZ5570@phunnypharm.org> <20040106002733.GA16769@suse.de>
Mime-Version: 1.0
In-Reply-To: <20040106002733.GA16769@suse.de>
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Wed Jan  7 11:47:04 2004
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: 8bit
Content-Disposition: inline
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Ben Collins <bcollins@debian.org>
Cc: linux1394-devel@lists.sourceforge.net

 On Tue, Jan 06, Olaf Hering wrote:

> > > The reason for this 'orphaned' scsi host is the second arg to
> > > scsi_add_host() in sbp2_add_host(). I havent look closer, but it seems
> > > that there is no clean way to get from the kernel block device name to
> > > the GUID.
> > 
> > Do you think we could use the unit-directory's device as the second arg?

The best way to solve it would be a scsi host for each drive. ide-scsi
does it as example.

../../devices/pci0001:01/0001:01:17.0/0.80000000:mac-io/0.0001f000:ata-4/ide0/0.1/host1/1:0:0:0/
and so on. Can you check if that is doable?


../../devices/pci0002:02/0002:02:0e.0/fw-host0/00010410100036e0/00010410100036e0-0/host0/0:0:0:0/
../../devices/pci0002:02/0002:02:0e.0/fw-host0/0001d20000038f29/0001d20000038f29-0/host1/1:0:0:0/
instead of
../../devices/platform/host0/0:0:0:0/
../../devices/platform/host0/0:0:1:0/

-- 
USB is for mice, FireWire is for men!

sUse lINUX ag, nÜRNBERG



