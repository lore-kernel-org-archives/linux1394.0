From: Ben Collins <bcollins@debian.org>
Subject: Re: static 2.4.21-rc1-cset-1.1122-to-1.1137 oops
Message-ID: <20030427000854.GM2774@phunnypharm.org>
References: <20030426173207.GA5296@suse.de> <20030426185214.GA7649@suse.de> <20030426233736.GK2774@phunnypharm.org> <20030426235104.GL2774@phunnypharm.org>
Mime-Version: 1.0
In-Reply-To: <20030426235104.GL2774@phunnypharm.org>
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Sat Apr 26 17:27:04 2003
Content-Type: text/plain; charset=us-ascii
Content-Transfer-Encoding: 8bit
Content-Disposition: inline
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Olaf Hering <olh@suse.de>
Cc: linux1394-devel@lists.sourceforge.net

On Sat, Apr 26, 2003 at 07:51:04PM -0400, Ben Collins wrote:
> On Sat, Apr 26, 2003 at 07:37:36PM -0400, Ben Collins wrote:
> > > Well, it worked once with cset 1.1130, somehow.
> > > The bug is that highmem_io is defined, so we branch at the end of
> > > initialize_merge_fn(). PCI_DMA_BUS_IS_PHYS is 1, and finally
> > > SHpnt->pci_dev is NULL...
> > > 
> > > Is there a better solution than this one?
> 
> Please give this a try.

My mistake, we need to set thsi during sbp2scsi_detect so that it will
be set for scan_scsis(). This patch should do the trick.

-- 
Debian     - http://www.debian.org/
Linux 1394 - http://www.linux1394.org/
Subversion - http://subversion.tigris.org/
Deqo       - http://www.deqo.com/



