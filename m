From: Olaf Hering <olh@suse.de>
Subject: Re: static 2.4.21-rc1-cset-1.1122-to-1.1137 oops
Message-ID: <20030427011516.GA16787@suse.de>
References: <20030426173207.GA5296@suse.de> <20030426185214.GA7649@suse.de> <20030427002301.GO2774@phunnypharm.org> <20030427004547.GA15588@suse.de> <20030427005001.GQ2774@phunnypharm.org>
Mime-Version: 1.0
In-Reply-To: <20030427005001.GQ2774@phunnypharm.org>
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Sat Apr 26 18:17:01 2003
Content-Type: text/plain; charset=us-ascii
Content-Transfer-Encoding: 8bit
Content-Disposition: inline
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Ben Collins <bcollins@debian.org>
Cc: linux1394-devel@lists.sourceforge.net

 On Sat, Apr 26, Ben Collins wrote:

> On Sun, Apr 27, 2003 at 02:45:47AM +0200, Olaf Hering wrote:
> >  On Sat, Apr 26, Ben Collins wrote:
> > 
> > > > 
> > > > Well, it worked once with cset 1.1130, somehow.
> > > > The bug is that highmem_io is defined, so we branch at the end of
> > > > initialize_merge_fn(). PCI_DMA_BUS_IS_PHYS is 1, and finally
> > > > SHpnt->pci_dev is NULL...
> > > > 
> > > > Is there a better solution than this one?
> > > > 
> > > 
> > > Remind me to wait atleast 1 hour after coming home from a cookout before
> > > checking email, creating patches and sending them out all willy-nilly.
> > > 
> > > Here's a patch that actually compiles and works. It should fix your
> > > problem, but let me know either way.
> > 
> > No go, its already NULL:
> > 
> > sbp2scsi_detect host-pdev 00000000
> 
> But scan_scsis() and thus initialize_merge_fn() doesn't get called until
> after the detect() callback. It looks something like this in the code:
> 
> scsi_register_host
> 
> 	detect(sbp2scsi_detect)
> 
> 		set scsi_host->pdev
> 	
> 	scan_scsis
> 
> 		initialize_merge_fn
> 
> 			use scsi_host->pdev
> 
> 
> I'm not sure how pdev is null in initialize_merge_fn if I set it in
> sbp2scsi_detect.

I'm not sure what ->pdev we want:
ohci1394: $Rev: 896 $ Ben Collins <bcollins@debian.org>
PCI: Enabling device 01:00.0 (0014 -> 0016)
ohci1394_0: Unexpected PCI resource length of 1000!
ohci1394_0: OHCI-1394 1.0 (PCI): IRQ=[24]  MMIO=[80801000-808017ff]  Max Packet=[2048]
add_host c05b0000
csr.c:add_host 93: c05b0000
add_host c05b0000
nodemgr.c:nodemgr_add_host 1424: c05b0000
host c05b0000 host->pdev c0371c00
highlevel.c:hpsb_register_highlevel 213: c01a66c4
highlevel.c:hpsb_register_highlevel 224: c01a66c4
sbp2.c:sbp2_add_host 964: c05b0000
sbp2_add_host host c05b0000 host->pdev c0371c00
sbp2scsi_detect host c0651c18 host-pdev 00000000
scsi1 : SCSI emulation for IEEE-1394 SBP-2 Devices

It seems to be ok in ->add_host, but scsi_detect has a different *host
-- 
USB is for mice, FireWire is for men!



