From: Olaf Hering <olh@suse.de>
Subject: Re: static 2.4.21-rc1-cset-1.1122-to-1.1137 oops
Message-ID: <20030426181958.GA6496@suse.de>
References: <20030426173207.GA5296@suse.de> <20030426174447.GA5847@suse.de>
Mime-Version: 1.0
In-Reply-To: <20030426174447.GA5847@suse.de>
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Sat Apr 26 11:21:01 2003
Content-Type: text/plain; charset=us-ascii
Content-Transfer-Encoding: 8bit
Content-Disposition: inline
List-Id: <linux1394-devel.lists.sourceforge.net>
To: linux1394-devel@lists.sourceforge.net

 On Sat, Apr 26, Olaf Hering wrote:

>  On Sat, Apr 26, Olaf Hering wrote:
> 
> > >>NIP; c00c4d38 <initialize_merge_fn+80/148>   <=====
> > Trace; c05ba140 <END_OF_CODE+37ca88/????>
> > Trace; c00c65d4 <scan_scsis+78/4f8>
> > Trace; c00bdf94 <scsi_register_host+2c4/3cc>
> > Trace; c00be8c0 <scsi_register_module+44/58>
> > Trace; c00e1d84 <sbp2_add_host+90/150>
> > Trace; c00d6d94 <hpsb_register_highlevel+c0/118>
> > Trace; c00e4270 <sbp2_module_init+44/ac>
> > Trace; c01d1644 <do_initcalls+30/50>
> > Trace; c01d1694 <do_basic_setup+30/40>
> > Trace; c000397c <init+14/1ac>
> > Trace; c00085e8 <arch_kernel_thread+2c/38>

2.4.21-rc1 dies with this patch applied:
http://linux.bkbits.net:8080/linux-2.4/patch@1.1130?nav=index.html|ChangeSet@-7d|cset@1.1130

Boots ok without this patch.

And the bug is, if there is no FW disk (or device) connected to the bus,
it does oops. Connecting one and it boots fine.

-- 
USB is for mice, FireWire is for men!



