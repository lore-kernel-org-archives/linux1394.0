From: Ben Collins <bcollins@debian.org>
Subject: Re: sysfs block device path points to legacy
Message-ID: <20040105163622.GZ5570@phunnypharm.org>
References: <20031206214631.GA8736@suse.de> <20031207011919.GD586@phunnypharm.org> <20040102162933.GA31417@suse.de>
Mime-Version: 1.0
In-Reply-To: <20040102162933.GA31417@suse.de>
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Mon Jan  5 09:25:01 2004
Content-Type: text/plain; charset=us-ascii
Content-Transfer-Encoding: 8bit
Content-Disposition: inline
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Olaf Hering <olh@suse.de>
Cc: linux1394-devel@lists.sourceforge.net

On Fri, Jan 02, 2004 at 05:29:33PM +0100, Olaf Hering wrote:
>  On Sat, Dec 06, Ben Collins wrote:
> 
> > On Sat, Dec 06, 2003 at 10:46:31PM +0100, Olaf Hering wrote:
> > > Hello,
> > > 
> > > should the sbp2 device symlink point to the real pci device instead of legacy?
> > > Using the svn repo doesnt change that.
> > 
> > All I do is make the pci device the ohci1394's parent (pdev->dev). Not
> > really sure what it causes it to look this way, but that seems to be
> > beyond my control.
> 
> The reason for this 'orphaned' scsi host is the second arg to
> scsi_add_host() in sbp2_add_host(). I havent look closer, but it seems
> that there is no clean way to get from the kernel block device name to
> the GUID.

Do you think we could use the unit-directory's device as the second arg?

-- 
Debian     - http://www.debian.org/
Linux 1394 - http://www.linux1394.org/
Subversion - http://subversion.tigris.org/
WatchGuard - http://www.watchguard.com/



