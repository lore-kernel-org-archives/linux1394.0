From: Olaf Hering <olh@suse.de>
Subject: Re: static 2.4.21-rc1-cset-1.1122-to-1.1137 oops
Message-ID: <20030427004547.GA15588@suse.de>
References: <20030426173207.GA5296@suse.de> <20030426185214.GA7649@suse.de> <20030427002301.GO2774@phunnypharm.org>
Mime-Version: 1.0
In-Reply-To: <20030427002301.GO2774@phunnypharm.org>
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Sat Apr 26 17:46:05 2003
Content-Type: text/plain; charset=us-ascii
Content-Transfer-Encoding: 8bit
Content-Disposition: inline
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Ben Collins <bcollins@debian.org>
Cc: linux1394-devel@lists.sourceforge.net

 On Sat, Apr 26, Ben Collins wrote:

> > 
> > Well, it worked once with cset 1.1130, somehow.
> > The bug is that highmem_io is defined, so we branch at the end of
> > initialize_merge_fn(). PCI_DMA_BUS_IS_PHYS is 1, and finally
> > SHpnt->pci_dev is NULL...
> > 
> > Is there a better solution than this one?
> > 
> 
> Remind me to wait atleast 1 hour after coming home from a cookout before
> checking email, creating patches and sending them out all willy-nilly.
> 
> Here's a patch that actually compiles and works. It should fix your
> problem, but let me know either way.

No go, its already NULL:

sbp2scsi_detect host-pdev 00000000


-- 
USB is for mice, FireWire is for men!



