From: Olaf Hering <olh@suse.de>
Subject: rmmod ohci1394 hangs with 2.6.6rc2, works with 2.6.5
Message-ID: <20040421112402.GA7570@suse.de>
Mime-Version: 1.0
Content-Type: multipart/mixed; boundary="+QahgC5+KEYLbs62"
Content-Disposition: inline
Content-Transfer-Encoding: 7bit
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Wed Apr 21 04:25:12 2004
List-Id: <linux1394-devel.lists.sourceforge.net>
To: linux1394-devel@lists.sourceforge.net

--+QahgC5+KEYLbs62
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: quoted-printable
Content-Disposition: inline


see attached message. rmmod the hostcontroller driver does not work
anymore with 2.6.6rc2, but it did work ok with 2.6.5.
this is required for powermanagement on intel.


--=20
USB is for mice, FireWire is for men!

sUse lINUX ag, n=C3=9CRNBERG

--+QahgC5+KEYLbs62
Content-Type: message/rfc822
Content-Disposition: inline

Return-Path: <bugzilla-admin@suse.de>
From: bugzilla-daemon@suse.de
To: olh@suse.de
Reply-To: bugmail@suse.de
Precedence: bulk 
MIME-Version: 1.0  
In-Reply-To: <20040420133227.39190.seife@suse.de>  
Subject: [Bug 39190] latest kerneltest kernel hangs at rmmod ohci1394  
X-Bugzilla-Reason: CC  
Message-Id: <20040421105328.ABD4627C0D74@bugzilla.suse.de>
Date: Wed, 21 Apr 2004 12:53:28 +0200 (CEST)
X-Virus-Scanned: by amavisd-new at scanhost.suse.de
X-Spam-Checker-Version: SpamAssassin 2.63 (2004-01-11) on wotan.suse.de
X-Spam-Level: 
X-Spam-Status: No, hits=-2.5 required=5.0 tests=AWL,BAYES_00,NO_REAL_NAME,
	REMOVE_REMOVAL_2WORD autolearn=no version=2.63
Content-Type: text/plain; charset=utf-8  

http://bugzilla.suse.de/show_bug.cgi?id=39190





------- Additional Comments From seife@suse.de  2004-04-21 12:53 -------
rmmod         D C28E3E5C  5740  6710   6671                     (NOTLB)
c28e3e88 00200086 00000010 c28e3e5c c28e3eb4 00000000 00000000 c28e3eb4
       c1152d60 00231857 be09abbf 0000009d c9084cd8 c28e2000 ca7e8ba4 c28e3ea4
       c28e3edc c02d4bee 00000000 c9084b30 c0116d50 00000000 00000000 00000001
Call Trace:
 [wait_for_completion+110/160] wait_for_completion+0x6e/0xa0
 [<c02d4bee>] wait_for_completion+0x6e/0xa0
 [default_wake_function+0/16] default_wake_function+0x0/0x10
 [<c0116d50>] default_wake_function+0x0/0x10
 [__group_send_sig_info+126/160] __group_send_sig_info+0x7e/0xa0
 [<c01210fe>] __group_send_sig_info+0x7e/0xa0
 [default_wake_function+0/16] default_wake_function+0x0/0x10
 [<c0116d50>] default_wake_function+0x0/0x10
 [__crc_netpoll_poll+917159/1255353] nodemgr_remove_host+0x34/0x60 [ieee1394]
 [<ccde15f4>] nodemgr_remove_host+0x34/0x60 [ieee1394]
 [__crc_netpoll_poll+898802/1255353] __unregister_host+0x5f/0x90 [ieee1394]
 [<ccddce3f>] __unregister_host+0x5f/0x90 [ieee1394]
 [__crc_netpoll_poll+901262/1255353] highlevel_remove_host+0x3b/0x70 [ieee1394]
 [<ccddd7db>] highlevel_remove_host+0x3b/0x70 [ieee1394]
 [__crc_netpoll_poll+897660/1255353] hpsb_remove_host+0x19/0x40 [ieee1394]
 [<ccddc9c9>] hpsb_remove_host+0x19/0x40 [ieee1394]
 [__crc_netpoll_poll+775908/1255353] ohci1394_pci_remove+0x41/0x1d0 [ohci1394]
 [<ccdbee31>] ohci1394_pci_remove+0x41/0x1d0 [ohci1394]
 [pci_device_remove+40/48] pci_device_remove+0x28/0x30
 [<c01d3838>] pci_device_remove+0x28/0x30
 [device_release_driver+70/80] device_release_driver+0x46/0x50
 [<c020f126>] device_release_driver+0x46/0x50
 [driver_detach+24/48] driver_detach+0x18/0x30
 [<c020f148>] driver_detach+0x18/0x30
 [bus_remove_driver+42/96] bus_remove_driver+0x2a/0x60
 [<c020f2fa>] bus_remove_driver+0x2a/0x60
 [driver_unregister+8/23] driver_unregister+0x8/0x17
 [<c020f618>] driver_unregister+0x8/0x17
 [pci_unregister_driver+11/32] pci_unregister_driver+0xb/0x20
 [<c01d398b>] pci_unregister_driver+0xb/0x20
 [sys_delete_module+292/368] sys_delete_module+0x124/0x170
 [<c0129a94>] sys_delete_module+0x124/0x170
 [unmap_vma_list+14/32] unmap_vma_list+0xe/0x20
 [<c014028e>] unmap_vma_list+0xe/0x20
 [do_munmap+217/288] do_munmap+0xd9/0x120
 [<c01405e9>] do_munmap+0xd9/0x120
 [sys_munmap+53/80] sys_munmap+0x35/0x50
 [<c0140665>] sys_munmap+0x35/0x50
 [sysenter_past_esp+82/121] sysenter_past_esp+0x52/0x79
 [<c0105be9>] sysenter_past_esp+0x52/0x79


--+QahgC5+KEYLbs62--



