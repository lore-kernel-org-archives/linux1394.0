Subject: Re: New Oops at boot with 2.6.3-mm1
From: Mark McPherson <mark@mahonia.com>
Reply-To: mark@mahonia.com
In-Reply-To: <20040218230848.GB456@phunnypharm.org>
References: <1077143358.2731.57.camel@mischief.mahonia.com>
	 <20040218145449.513a54b2.akpm@osdl.org>
	 <20040218230848.GB456@phunnypharm.org>
Message-Id: <1077150546.2577.16.camel@mischief.mahonia.com>
Mime-Version: 1.0
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Wed Feb 18 16:35:00 2004
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Ben Collins <bcollins@debian.org>
Cc: Andrew Morton <akpm@osdl.org>, linux1394-devel@lists.sourceforge.net

Ben,

With that patch applied, the boot-time oops is gone.

I can successfully power up, attach, mount and read an external IEEE1394
drive, then unmount it.

If I then power-cycle the external drive after unmounting it (but while
leaving it connected to the IEEE1394 bus) I generate a new, non-fatal
oops:

Feb 18 16:18:12 mischief kernel: Unable to handle kernel paging request
at virtual address fffffffc
Feb 18 16:18:12 mischief kernel:  printing eip:
Feb 18 16:18:12 mischief kernel: c0262d60
Feb 18 16:18:12 mischief kernel: *pde = 00002067
Feb 18 16:18:12 mischief kernel: Oops: 0000 [#1]
Feb 18 16:18:12 mischief kernel: PREEMPT 
Feb 18 16:18:12 mischief kernel: CPU:    0
Feb 18 16:18:12 mischief kernel: EIP:   
0060:[nodemgr_ud_update_pdrv+64/96]    Not tainted VLI
Feb 18 16:18:12 mischief kernel: EFLAGS: 00010293
Feb 18 16:18:12 mischief kernel: EIP is at
nodemgr_ud_update_pdrv+0x40/0x60
Feb 18 16:18:12 mischief kernel: eax: fffffff4   ebx: f705bb0c   ecx:
00000000   edx: f7997240
Feb 18 16:18:12 mischief kernel: esi: f705bb0c   edi: f705bac0   ebp:
c03a22e0   esp: f7d87f78
Feb 18 16:18:12 mischief kernel: ds: 007b   es: 007b   ss: 0068
Feb 18 16:18:12 mischief kernel: Process knodemgrd_0 (pid: 9,
threadinfo=f7d86000 task=c1b8a630)
Feb 18 16:18:12 mischief kernel: Stack: c025bb0b f705baf4 f7997258
f7997240 c0262deb f705bac0 00000004 f79972f0 
Feb 18 16:18:12 mischief kernel:        f7dcec58 c03a232c c0263113
f7dcec58 f7997200 f7d98000 00000007 f7dcec70 
Feb 18 16:18:12 mischief kernel:        f7dcec58 00000004 c03a2150
c0263555 f7dcec58 00000007 f7d86000 00000007 
Feb 18 16:18:12 mischief kernel: Call Trace:
Feb 18 16:18:12 mischief kernel:  [hpsb_send_phy_config+203/272]
hpsb_send_phy_config+0xcb/0x110
Feb 18 16:18:12 mischief kernel:  [nodemgr_probe_ne+107/160]
nodemgr_probe_ne+0x6b/0xa0
Feb 18 16:18:12 mischief kernel:  [nodemgr_node_probe+83/272]
nodemgr_node_probe+0x53/0x110
Feb 18 16:18:12 mischief kernel:  [nodemgr_host_thread+389/432]
nodemgr_host_thread+0x185/0x1b0
Feb 18 16:18:12 mischief kernel:  [nodemgr_host_thread+0/432]
nodemgr_host_thread+0x0/0x1b0
Feb 18 16:18:12 mischief kernel:  [kernel_thread_helper+5/12]
kernel_thread_helper+0x5/0xc
Feb 18 16:18:12 mischief kernel: 
Feb 18 16:18:12 mischief kernel: Code: 4c 39 f3 74 1d 8d b6 00 00 00 00
8d 43 cc 89 04 24 e8 d5 ff ff ff 8b 1b 8b 03 0f 18 00 90 39 f3 75 e9 8b
87 a4 00 00 00 83 e8 0c <8b> 5
0 08 85 d2 75 07 83 c4 04 5b 5e 5f c3 89 3c 24 ff 50 08 eb 

Dunno whether cycling the power with the drive still physically attached
but unmounted is a "legal" operation or not.  I think it used to survive
this successfully (I use the external drive infrequently for backup) and
can easily try it later with a vanilla kernel or an old -mm kernel for
comparison.

Cheers,
Mark








On Wed, 2004-02-18 at 15:08, Ben Collins wrote:
> On Wed, Feb 18, 2004 at 02:54:49PM -0800, Andrew Morton wrote:
> > 
> > Ben, 2.6.3-mm1 is using your 1394 tree as of about twenty hours ago.
> 
> Give this patch a try:
> 
> 
> ===== drivers/ieee1394/sbp2.c 1.53 vs edited =====
> --- 1.53/drivers/ieee1394/sbp2.c	Tue Feb 17 07:47:23 2004
> +++ edited/drivers/ieee1394/sbp2.c	Wed Feb 18 18:07:42 2004
> @@ -808,7 +808,8 @@
>  
>  	hi = hpsb_get_hostinfo(&sbp2_highlevel, host);
>  
> -	scsi_block_requests(hi->scsi_host);
> +	if (hi)
> +		scsi_block_requests(hi->scsi_host);
>  }
>  
> 



