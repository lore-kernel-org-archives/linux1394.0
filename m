Subject: video1394 failure
From: Damien Douxchamps <d.douxchamps@tele.ucl.ac.be>
Content-Type: multipart/mixed; boundary="=-J7dc8wRszTZURophkzZz"
Message-Id: <1072096257.634.33.camel@spiff>
Mime-Version: 1.0
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Mon Dec 22 04:31:03 2003
List-Id: <linux1394-devel.lists.sourceforge.net>
To: linux 1394 development list <linux1394-devel@lists.sourceforge.net>, libdc1394-devel <libdc1394-devel@lists.sourceforge.net>

--=-J7dc8wRszTZURophkzZz
X-MIME-Autoconverted: from 8bit to quoted-printable by castor.tele.ucl.ac.be id hBMCUk8C011408
Content-Type: text/plain; charset="ISO-8859-1"
Content-Transfer-Encoding: quoted-printable

Hi all,

I just switched to kernel 2.6.0 and now the video capture does not work
anymore. The following command at line 286 of dc1394_capture.c fails:

ioctl(camera->dma_fd, VIDEO1394_LISTEN_CHANNEL, &vmmap)

Is there something special to do to make video1394 work with 2.6.0? If I
use the same configuration with 2.4.22 it works well... Modules do not
report any problems when loaded in both cases.

I have attached the content of /var/log/messages after unloading the
video1394 module, as I've never seen this kind of output before (AFAIK,
it could just as well be just a 2.6.0 normal output)

Any idea what's going on?

Damien
--=20
  _    Damien Douxchamps
 (=B0-   PhD Student / Research Assistant
 //\   Image Processing Group, Telecom Laboratory, UCL, Belgium
 V_/_  http://www.tele.ucl.ac.be/MEMBERS/Douxchamps_Damien_e.html

--=-J7dc8wRszTZURophkzZz
Content-Disposition: attachment; filename=video1394_failure_log
Content-Type: text/plain; name=video1394_failure_log; charset=ISO-8859-1
Content-Transfer-Encoding: 7bit

Dec 22 13:21:45 spiff kernel: video1394: Removed video1394 module
Dec 22 13:21:45 spiff kernel: Call Trace:
Dec 22 13:21:45 spiff kernel:  [schedule+1393/1398] schedule+0x571/0x576
Dec 22 13:21:45 spiff kernel:  [try_to_wake_up+173/357] try_to_wake_up+0xad/0x165
Dec 22 13:21:45 spiff kernel:  [wait_for_completion+118/202] wait_for_completion+0x76/0xca
Dec 22 13:21:45 spiff kernel:  [default_wake_function+0/18] default_wake_function+0x0/0x12
Dec 22 13:21:45 spiff kernel:  [default_wake_function+0/18] default_wake_function+0x0/0x12
Dec 22 13:21:45 spiff kernel:  [kill_proc_info+99/101] kill_proc_info+0x63/0x65
Dec 22 13:21:45 spiff kernel:  [acqseq_lock.5+541993549/1069042584] nodemgr_remove_host+0x4f/0x90 [ieee1394]
Dec 22 13:21:45 spiff kernel:  [acqseq_lock.5+541976012/1069042584] highlevel_remove_host+0x6d/0x7d [ieee1394]
Dec 22 13:21:45 spiff kernel:  [acqseq_lock.5+541289815/1069042584] ohci1394_pci_remove+0x3e/0x22a [ohci1394]
Dec 22 13:21:45 spiff kernel:  [pci_device_remove+59/61] pci_device_remove+0x3b/0x3d
Dec 22 13:21:45 spiff kernel:  [device_release_driver+100/102] device_release_driver+0x64/0x66
Dec 22 13:21:45 spiff kernel:  [driver_detach+32/46] driver_detach+0x20/0x2e
Dec 22 13:21:45 spiff kernel:  [bus_remove_driver+61/117] bus_remove_driver+0x3d/0x75
Dec 22 13:21:45 spiff kernel:  [driver_unregister+19/40] driver_unregister+0x13/0x28
Dec 22 13:21:45 spiff kernel:  [pci_unregister_driver+22/38] pci_unregister_driver+0x16/0x26
Dec 22 13:21:45 spiff kernel:  [acqseq_lock.5+541290967/1069042584] ohci1394_cleanup+0xf/0x13 [ohci1394]
Dec 22 13:21:45 spiff kernel:  [sys_delete_module+314/432] sys_delete_module+0x13a/0x1b0
Dec 22 13:21:45 spiff kernel:  [do_munmap+232/387] do_munmap+0xe8/0x183
Dec 22 13:21:45 spiff kernel:  [syscall_call+7/11] syscall_call+0x7/0xb
Dec 22 13:21:45 spiff kernel: 
Dec 22 13:21:45 spiff kernel: Call Trace:
Dec 22 13:21:45 spiff kernel:  [schedule+1393/1398] schedule+0x571/0x576
Dec 22 13:21:45 spiff kernel:  [try_to_wake_up+173/357] try_to_wake_up+0xad/0x165
Dec 22 13:21:45 spiff kernel:  [wait_for_completion+118/202] wait_for_completion+0x76/0xca
Dec 22 13:21:45 spiff kernel:  [default_wake_function+0/18] default_wake_function+0x0/0x12
Dec 22 13:21:45 spiff kernel:  [default_wake_function+0/18] default_wake_function+0x0/0x12
Dec 22 13:21:45 spiff kernel:  [queue_work+136/155] queue_work+0x88/0x9b
Dec 22 13:21:45 spiff kernel:  [call_usermodehelper+196/207] call_usermodehelper+0xc4/0xcf
Dec 22 13:21:45 spiff kernel:  [__call_usermodehelper+0/101] __call_usermodehelper+0x0/0x65
Dec 22 13:21:45 spiff kernel:  [acqseq_lock.5+541990069/1069042584] nodemgr_hotplug+0x1ce/0x205 [ieee1394]
Dec 22 13:21:45 spiff kernel:  [kset_hotplug+553/653] kset_hotplug+0x229/0x28d
Dec 22 13:21:45 spiff kernel:  [kobject_del+105/107] kobject_del+0x69/0x6b
Dec 22 13:21:45 spiff kernel:  [device_del+112/155] device_del+0x70/0x9b
Dec 22 13:21:45 spiff kernel:  [device_unregister+19/35] device_unregister+0x13/0x23
Dec 22 13:21:45 spiff kernel:  [acqseq_lock.5+541985088/1069042584] nodemgr_remove_node_uds+0x20/0x2e [ieee1394]
Dec 22 13:21:45 spiff kernel:  [acqseq_lock.5+541985124/1069042584] nodemgr_remove_ne+0x16/0x6f [ieee1394]
Dec 22 13:21:45 spiff kernel:  [acqseq_lock.5+541985246/1069042584] nodemgr_remove_host_dev+0x21/0x80 [ieee1394]
Dec 22 13:21:45 spiff kernel:  [acqseq_lock.5+541976012/1069042584] highlevel_remove_host+0x6d/0x7d [ieee1394]
Dec 22 13:21:45 spiff kernel:  [acqseq_lock.5+541289815/1069042584] ohci1394_pci_remove+0x3e/0x22a [ohci1394]
Dec 22 13:21:45 spiff kernel:  [pci_device_remove+59/61] pci_device_remove+0x3b/0x3d
Dec 22 13:21:45 spiff kernel:  [device_release_driver+100/102] device_release_driver+0x64/0x66
Dec 22 13:21:45 spiff kernel:  [driver_detach+32/46] driver_detach+0x20/0x2e
Dec 22 13:21:45 spiff kernel:  [bus_remove_driver+61/117] bus_remove_driver+0x3d/0x75
Dec 22 13:21:45 spiff kernel:  [driver_unregister+19/40] driver_unregister+0x13/0x28
Dec 22 13:21:45 spiff kernel:  [pci_unregister_driver+22/38] pci_unregister_driver+0x16/0x26
Dec 22 13:21:45 spiff kernel:  [acqseq_lock.5+541290967/1069042584] ohci1394_cleanup+0xf/0x13 [ohci1394]
Dec 22 13:21:45 spiff kernel:  [sys_delete_module+314/432] sys_delete_module+0x13a/0x1b0
Dec 22 13:21:45 spiff kernel:  [do_munmap+232/387] do_munmap+0xe8/0x183
Dec 22 13:21:45 spiff kernel:  [syscall_call+7/11] syscall_call+0x7/0xb
Dec 22 13:21:45 spiff kernel: 
Dec 22 13:21:45 spiff kernel: Call Trace:
Dec 22 13:21:45 spiff kernel:  [schedule+1393/1398] schedule+0x571/0x576
Dec 22 13:21:45 spiff kernel:  [try_to_wake_up+173/357] try_to_wake_up+0xad/0x165
Dec 22 13:21:45 spiff kernel:  [wait_for_completion+118/202] wait_for_completion+0x76/0xca
Dec 22 13:21:45 spiff kernel:  [default_wake_function+0/18] default_wake_function+0x0/0x12
Dec 22 13:21:45 spiff kernel:  [default_wake_function+0/18] default_wake_function+0x0/0x12
Dec 22 13:21:45 spiff kernel:  [queue_work+136/155] queue_work+0x88/0x9b
Dec 22 13:21:45 spiff kernel:  [call_usermodehelper+196/207] call_usermodehelper+0xc4/0xcf
Dec 22 13:21:45 spiff kernel:  [__call_usermodehelper+0/101] __call_usermodehelper+0x0/0x65
Dec 22 13:21:45 spiff kernel:  [acqseq_lock.5+541990069/1069042584] nodemgr_hotplug+0x1ce/0x205 [ieee1394]
Dec 22 13:21:45 spiff kernel:  [kset_hotplug+553/653] kset_hotplug+0x229/0x28d
Dec 22 13:21:45 spiff kernel:  [kobject_del+105/107] kobject_del+0x69/0x6b
Dec 22 13:21:45 spiff kernel:  [device_del+112/155] device_del+0x70/0x9b
Dec 22 13:21:45 spiff kernel:  [device_unregister+19/35] device_unregister+0x13/0x23
Dec 22 13:21:45 spiff kernel:  [acqseq_lock.5+541985088/1069042584] nodemgr_remove_node_uds+0x20/0x2e [ieee1394]
Dec 22 13:21:45 spiff kernel:  [acqseq_lock.5+541985124/1069042584] nodemgr_remove_ne+0x16/0x6f [ieee1394]
Dec 22 13:21:45 spiff kernel:  [acqseq_lock.5+541985246/1069042584] nodemgr_remove_host_dev+0x21/0x80 [ieee1394]
Dec 22 13:21:45 spiff kernel:  [acqseq_lock.5+541976012/1069042584] highlevel_remove_host+0x6d/0x7d [ieee1394]
Dec 22 13:21:45 spiff kernel:  [acqseq_lock.5+541289815/1069042584] ohci1394_pci_remove+0x3e/0x22a [ohci1394]
Dec 22 13:21:45 spiff kernel:  [pci_device_remove+59/61] pci_device_remove+0x3b/0x3d
Dec 22 13:21:45 spiff kernel:  [device_release_driver+100/102] device_release_driver+0x64/0x66
Dec 22 13:21:45 spiff kernel:  [driver_detach+32/46] driver_detach+0x20/0x2e
Dec 22 13:21:45 spiff kernel:  [bus_remove_driver+61/117] bus_remove_driver+0x3d/0x75
Dec 22 13:21:45 spiff kernel:  [driver_unregister+19/40] driver_unregister+0x13/0x28
Dec 22 13:21:45 spiff kernel:  [pci_unregister_driver+22/38] pci_unregister_driver+0x16/0x26
Dec 22 13:21:45 spiff kernel:  [acqseq_lock.5+541290967/1069042584] ohci1394_cleanup+0xf/0x13 [ohci1394]
Dec 22 13:21:45 spiff kernel:  [sys_delete_module+314/432] sys_delete_module+0x13a/0x1b0
Dec 22 13:21:45 spiff kernel:  [do_munmap+232/387] do_munmap+0xe8/0x183
Dec 22 13:21:45 spiff kernel:  [syscall_call+7/11] syscall_call+0x7/0xb
Dec 22 13:21:45 spiff kernel: 
Dec 22 13:21:46 spiff kernel: ohci1394_0: Soft reset finished
Dec 22 13:21:46 spiff kernel: ohci1394_0: Freeing dma_rcv_ctx 0
Dec 22 13:21:46 spiff kernel: ohci1394_0: Freeing dma_rcv_ctx 0
Dec 22 13:21:46 spiff kernel: ohci1394_0: Freeing dma_trm_ctx 0
Dec 22 13:21:46 spiff kernel: ohci1394_0: Freeing dma_trm_ctx 1

--=-J7dc8wRszTZURophkzZz--




