From: Ben Collins <bcollins@debian.org>
Subject: Re: sysfs block device path points to legacy
Message-ID: <20031207011919.GD586@phunnypharm.org>
References: <20031206214631.GA8736@suse.de>
Mime-Version: 1.0
In-Reply-To: <20031206214631.GA8736@suse.de>
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Sat Dec  6 17:33:01 2003
Content-Type: text/plain; charset=us-ascii
Content-Transfer-Encoding: 8bit
Content-Disposition: inline
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Olaf Hering <olh@suse.de>
Cc: linux1394-devel@lists.sourceforge.net

On Sat, Dec 06, 2003 at 10:46:31PM +0100, Olaf Hering wrote:
> Hello,
> 
> should the sbp2 device symlink point to the real pci device instead of legacy?
> Using the svn repo doesnt change that.

All I do is make the pci device the ohci1394's parent (pdev->dev). Not
really sure what it causes it to look this way, but that seems to be
beyond my control.

-- 
Debian     - http://www.debian.org/
Linux 1394 - http://www.linux1394.org/
Subversion - http://subversion.tigris.org/
WatchGuard - http://www.watchguard.com/



