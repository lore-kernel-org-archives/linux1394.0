Subject: Re: firewire and/or sbp2 problem with rc2-mm3, but not rc2-mm2
Message-ID: <20050531131237.GA4968@gamma.logic.tuwien.ac.at>
References: <20050412111859.GA29765@gamma.logic.tuwien.ac.at> <20050525222445.68f91a32.akpm@osdl.org>
Mime-Version: 1.0
In-Reply-To: <20050525222445.68f91a32.akpm@osdl.org>
From: Norbert Preining <preining@at43.tuwien.ac.at>
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Tue May 31 06:14:10 2005
Content-Type: text/plain; charset=iso-8859-15
Content-Transfer-Encoding: 8bit
Content-Disposition: inline
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Andrew Morton <akpm@osdl.org>
Cc: linux1394-devel@lists.sourceforge.net

Hi Andrew! Hi 1394 developers!

On Mit, 25 Mai 2005, Andrew Morton wrote:
> Norbert, you have so many bugs!

Sorry, maybe it is because I am a mathematician!

> Can you tell us if this one is fixed in 2.6.12-rc5 and/or 2.6.12-rc5-mm1?

(Running 2.6.12-rc5-mm1)

Yes and no. The same problems happens still, but now I know WHEN it
happens and how I can reproduce it:

Boot windows with disk external disk attached
windows sees this disk, and does whatever it thinks, don't ask me.

Do NOT call the "Safe remove external disk etc" in Windows (i.e.
unmount)

then reboot with running disk to linux

bam.

linux does not recognize the disk, modprobing sbp2 by hand does not
change anything, and rmmoding ohci1394 hangs, this time a bit different
than the last time:
rmmod         D DF0E6554     0  5292   5233                     (NOTLB)
cf0bbe04 00000046 00000000 df0e6554 c0170149 c0372f60 cf0bbe34 dd13bb00 
       00000000 df7a20b0 000008e3 e180c2cf 00000050 cf725a10 cf725b38 df073c58 
       cf0ba000 cf0ba000 cf0bbe58 c03097e8 00000000 cf725a10 c0119030 00000000 
Call Trace:
 [<c0170149>] dput_recursive+0x19/0x2e0
 [<c03097e8>] wait_for_completion+0x78/0xf0
 [<c0119030>] default_wake_function+0x0/0x10
 [<c022bb54>] class_dev_release+0x64/0x70
 [<c0119030>] default_wake_function+0x0/0x10
 [<c01c902b>] kobject_cleanup+0x8b/0xa0
 [<e096d290>] __nodemgr_remove_host_dev+0x0/0x10 [ieee1394]
 [<c0229f7b>] device_del+0x1b/0x80
 [<c0229fe8>] device_unregister+0x8/0x10
 [<e096d270>] nodemgr_remove_ne+0x70/0x90 [ieee1394]
 [<e096d298>] __nodemgr_remove_host_dev+0x8/0x10 [ieee1394]
 [<c022a043>] device_for_each_child+0x33/0x50
 [<e096d2b2>] nodemgr_remove_host_dev+0x12/0x40 [ieee1394]
 [<e096a017>] __unregister_host+0xc7/0xd0 [ieee1394]
 [<c0130620>] autoremove_wake_function+0x0/0x50
 [<e096aa8b>] highlevel_remove_host+0x3b/0x70 [ieee1394]
 [<e09699f8>] hpsb_remove_host+0x38/0x60 [ieee1394]
 [<e095d433>] ohci1394_pci_remove+0x53/0x220 [ohci1394]
 [<c018eda5>] sysfs_hash_and_remove+0xd5/0x105
 [<c01d2008>] pci_device_remove+0x28/0x30
 [<c022b36b>] __device_release_driver+0x6b/0x80
 [<c022b411>] driver_detach+0x61/0x83
 [<c022ae26>] bus_remove_driver+0x26/0x40
 [<c022b63b>] driver_unregister+0xb/0x20
 [<c01d223b>] pci_unregister_driver+0xb/0x20
 [<e095d8c0>] ohci1394_cleanup+0x0/0xa [ohci1394]
 [<c013502d>] sys_delete_module+0x12d/0x160
 [<c014e12a>] unmap_vma_list+0x1a/0x30
 [<c014e4ba>] do_munmap+0xfa/0x130
 [<c014e530>] sys_munmap+0x40/0x70
 [<c0103155>] syscall_call+0x7/0xb

I hope this helps.

I don't know if you consider this a bug or just a mishandling of the
user, but at least IMHO I think this is not a good handling of the
situation.


> > I have a bit of a problem with firewire. WIth 2.6.12-rc2-mm3 it does not
> > recognize my external hard disk any more:
> > 
> > I use an external hard disk via firewire, and when I plug it in I get:
> > vmunix: sbp2: $Rev: 1219 $ Ben Collins <bcollins@debian.org>
> > vmunix: Device not ready. Make sure there is a disc in the drive.
> > 
> > With -mm2 it was working, also with older kernels.
> > 
> > Now, there is also a problem with removing modules:
> > 
> > I remove sbp2, works.
> > 
> > Then I try to remove ohci1394 and it stucks:
> > vmunix: rmmod         D C036EBC0     0  5310 5175                     (NOTLB)
> > vmunix: cec79de8 00200246 cec79dd0 c036ebc0 cec79e18 d9c40500 dec808ec df7923bc 
> > vmunix:        00000941 f7ae5f13 0000004d cf8dea90 cf8debb8 defc4058 cec78000 cec78000 
> > vmunix:        cec79e3c c0305e08 00000000 cf8dea90 c0117bb0 00000000 00000000 defc4150 
> > vmunix: Call Trace:
> > vmunix:  [<c0305e08>] wait_for_completion+0x78/0xf0
> > vmunix:  [<c0117bb0>] default_wake_function+0x0/0x10
> > vmunix:  [<c0227c64>] class_dev_release+0x64/0x70
> > vmunix:  [<c0117bb0>] default_wake_function+0x0/0x10
> > vmunix:  [<c01c64db>] kobject_cleanup+0x8b/0xa0
> > vmunix:  [<e096b400>] __nodemgr_remove_host_dev+0x0/0x10 [ieee1394]
> > vmunix:  [<c02260cb>] device_del+0x1b/0x80
> > vmunix:  [<c0226138>] device_unregister+0x8/0x10
> > vmunix:  [<e096b3e0>] nodemgr_remove_ne+0x70/0x90 [ieee1394]
> > vmunix:  [<e096b408>] __nodemgr_remove_host_dev+0x8/0x10 [ieee1394]
> > vmunix:  [<c0226193>] device_for_each_child+0x33/0x50
> > vmunix:  [<e096b422>] nodemgr_remove_host_dev+0x12/0x40 [ieee1394]
> > kernel:  [exit_notify+766/2080] exit_notify+0x2fe/0x820
> > vmunix:  [<e0968187>] __unregister_host+0xc7/0xd0 [ieee1394]
> > vmunix:  [<c012f080>] autoremove_wake_function+0x0/0x50
> > vmunix:  [<e0968bfb>] highlevel_remove_host+0x3b/0x70 [ieee1394]
> > vmunix:  [<e0967b68>] hpsb_remove_host+0x38/0x60 [ieee1394]
> > vmunix:  [<e095c3a0>] ohci1394_pci_remove+0x60/0x230 [ohci1394]
> > vmunix:  [<c018c2a5>] sysfs_hash_and_remove+0xd5/0x105
> > vmunix:  [<c01cf288>] pci_device_remove+0x28/0x30
> > vmunix:  [<c022752f>] device_release_driver+0x7f/0x90
> > vmunix:  [<c0227545>] __remove_driver+0x5/0x10
> > vmunix:  [<c0227635>] driver_for_each_device+0x45/0x60
> > vmunix:  [<c0227563>] driver_detach+0x13/0x15
> > vmunix:  [<c0227540>] __remove_driver+0x0/0x10
> > vmunix:  [<c0226fd6>] bus_remove_driver+0x26/0x40
> > vmunix:  [<c022774b>] driver_unregister+0xb/0x20
> > vmunix:  [<c01cf48b>] pci_unregister_driver+0xb/0x20
> > vmunix:  [<e095c830>] ohci1394_cleanup+0x0/0xa [ohci1394]
> > vmunix:  [<c0133a3d>] sys_delete_module+0x12d/0x160
> > vmunix:  [<c014c29a>] unmap_vma_list+0x1a/0x30
> > vmunix:  [<c014c60a>] do_munmap+0xfa/0x130
> > vmunix:  [<c014c680>] sys_munmap+0x40/0x70
> > vmunix:  [<c0103095>] syscall_call+0x7/0xb
> > kernel:  [do_futex+53/144] do_futex+0x35/0x90
> > 
> > 

Best wishes

Norbert

-------------------------------------------------------------------------------
Dr. Norbert Preining <preining AT logic DOT at>             Università di Siena
sip:preining@at43.tuwien.ac.at                             +43 (0) 59966-690018
gpg DSA: 0x09C5B094      fp: 14DF 2E6C 0307 BE6D AD76  A9C0 D2BF 4AA3 09C5 B094
-------------------------------------------------------------------------------
ADRIGOLE (n.)
The centrepiece of a merry-go-round on which the man with the tickets
stands unnervingly still.
			--- Douglas Adams, The Meaning of Liff



