From: Ben Collins <bcollins@debian.org>
Subject: Re: static 2.4.21-rc1-cset-1.1122-to-1.1137 oops
Message-ID: <20030427005730.GS2774@phunnypharm.org>
References: <20030426173207.GA5296@suse.de> <20030426185214.GA7649@suse.de> <20030427002301.GO2774@phunnypharm.org> <20030427004547.GA15588@suse.de>
Mime-Version: 1.0
In-Reply-To: <20030427004547.GA15588@suse.de>
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Sat Apr 26 18:15:10 2003
Content-Type: text/plain; charset=us-ascii
Content-Transfer-Encoding: 8bit
Content-Disposition: inline
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Olaf Hering <olh@suse.de>
Cc: linux1394-devel@lists.sourceforge.net

On Sun, Apr 27, 2003 at 02:45:47AM +0200, Olaf Hering wrote:
>  On Sat, Apr 26, Ben Collins wrote:
> 
> > > 
> > > Well, it worked once with cset 1.1130, somehow.
> > > The bug is that highmem_io is defined, so we branch at the end of
> > > initialize_merge_fn(). PCI_DMA_BUS_IS_PHYS is 1, and finally
> > > SHpnt->pci_dev is NULL...
> > > 
> > > Is there a better solution than this one?
> > > 
> > 
> > Remind me to wait atleast 1 hour after coming home from a cookout before
> > checking email, creating patches and sending them out all willy-nilly.
> > 
> > Here's a patch that actually compiles and works. It should fix your
> > problem, but let me know either way.
> 
> No go, its already NULL:
> 
> sbp2scsi_detect host-pdev 00000000

I need you to recheck this. It seems thoroughly impossible. host->pdev
is set in the pcilynx and ohci1394 probe functions before the host is
added with hpsb_add_host(), which is when the add_host callbacks are
done.

If host->pdev was NULL, sbp2 would not work even if you did take the
highmem_io away, since all the pci_dma routines would fail (see them all
using host->pdev as a parameter?).

-- 
Debian     - http://www.debian.org/
Linux 1394 - http://www.linux1394.org/
Subversion - http://subversion.tigris.org/
Deqo       - http://www.deqo.com/



