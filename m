Date: Tue, 27 Apr 2010 22:16:09 +0200 (CEST)
From: Stefan Richter <stefanr@s5r6.in-berlin.de>
Subject: Re: [PATCH] Fixed tlabel exhaustion problem
In-Reply-To: <4BD68D14.2080108@ladisch.de>
Message-ID: <tkrat.ce7a5bfa736c4575@s5r6.in-berlin.de>
References: <1272065245-10192-1-git-send-email-phurley@charter.net> 
	<4BD24127.7010106@s5r6.in-berlin.de> <1272111699.3190.2504.camel@thor>
	<4BD2F237.8060004@s5r6.in-berlin.de> <4BD68D14.2080108@ladisch.de>
MIME-Version: 1.0
Content-Type: TEXT/PLAIN; CHARSET=us-ascii
Content-Transfer-Encoding: 8bit
Content-Disposition: INLINE
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Clemens Ladisch <clemens@ladisch.de>
Cc: linux1394-devel@lists.sourceforge.net

Clemens Ladisch wrote:
> (This patch got almost no testing, and I'm not sure that I've placed the
> del_timer_sync calls at the right places.)
> 
> --8<--------------------------------------------------------------------
> firewire: core: use separate timeout for each transaction
> 
> Using a single timeout for all transaction that need to be flushed does
> not work if the submission of new transactions can defer the timeout
> indefinitely into the future.  We need to have timeouts that do not
> change due to other transactions; the simplest way to do this is with a
> separate timer for each transaction.

I gave it a bit of testing with quick runs of Kino + a DV camcorder,
Coriander and an IIDC camera, and "diff --recursive" on 10 GB of files
on two disks, OxSemi 924 and 936 based.

The only remarkable events so far were lockdep complaints about missing
annotations of a few stack-allocated struct fw_transaction instances;
four from fw-core, one from fw-cdev:

firewire_ohci 0000:03:03.0: PCI INT A -> GSI 19 (level, low) -> IRQ 19
firewire_ohci: Added fw-ohci device 0000:03:03.0, OHCI v1.0, 8 IR + 8 IT contexts, quirks 0x0
ODEBUG: object is on stack, but not annotated
------------[ cut here ]------------
WARNING: at lib/debugobjects.c:292 __debug_object_init+0x256/0x2eb()
Hardware name: Macmini1,1
Modules linked in: firewire_ohci firewire_core nfs lockd sunrpc snd_hda_codec_idt snd_hda_intel snd_hda_codec snd_pcm applesmc led_class snd_timer i2c_i801 rtc input_polldev snd sg sky2 snd_page_alloc thermal
Pid: 9, comm: events/0 Not tainted 2.6.34-rc5 #5
Call Trace:
 [<c102874d>] warn_slowpath_common+0x60/0x90
 [<c102878a>] warn_slowpath_null+0xd/0x10
 [<c10f7de5>] __debug_object_init+0x256/0x2eb
 [<c10f7ea5>] debug_object_init+0x13/0x16
 [<c1031849>] init_timer_key+0x16/0x47
 [<f84a61e9>] fw_send_request+0xcc/0x224 [firewire_core]
 [<f84a63a6>] fw_run_transaction+0x65/0x99 [firewire_core]
 [<f84a60f7>] ? transaction_callback+0x0/0x26 [firewire_core]
 [<f84a5e4d>] ? split_transaction_timeout_callback+0x0/0x8b [firewire_core]
 [<c1049c08>] ? __lock_acquire+0x1473/0x1482
 [<f84a13af>] fw_card_bm_work+0x12b/0x308 [firewire_core]
 [<c1036ba8>] worker_thread+0x16a/0x242
 [<c1036b61>] ? worker_thread+0x123/0x242
 [<f84a1284>] ? fw_card_bm_work+0x0/0x308 [firewire_core]
 [<c1039dad>] ? autoremove_wake_function+0x0/0x33
 [<c1036a3e>] ? worker_thread+0x0/0x242
 [<c1039add>] kthread+0x61/0x66
 [<c1039a7c>] ? kthread+0x0/0x66
 [<c1002d7a>] kernel_thread_helper+0x6/0x1a
---[ end trace 85be3ed6714c0727 ]---
ODEBUG: object is on stack, but not annotated
------------[ cut here ]------------
WARNING: at lib/debugobjects.c:292 __debug_object_init+0x256/0x2eb()
Hardware name: Macmini1,1
Modules linked in: firewire_ohci firewire_core nfs lockd sunrpc snd_hda_codec_idt snd_hda_intel snd_hda_codec snd_pcm applesmc led_class snd_timer i2c_i801 rtc input_polldev snd sg sky2 snd_page_alloc thermal
Pid: 9, comm: events/0 Tainted: G        W  2.6.34-rc5 #5
Call Trace:
 [<c102874d>] warn_slowpath_common+0x60/0x90
 [<c102878a>] warn_slowpath_null+0xd/0x10
 [<c10f7de5>] __debug_object_init+0x256/0x2eb
 [<c10f7ea5>] debug_object_init+0x13/0x16
 [<c1031849>] init_timer_key+0x16/0x47
 [<f84a61e9>] fw_send_request+0xcc/0x224 [firewire_core]
 [<f84a63a6>] fw_run_transaction+0x65/0x99 [firewire_core]
 [<f84a60f7>] ? transaction_callback+0x0/0x26 [firewire_core]
 [<f84a5e4d>] ? split_transaction_timeout_callback+0x0/0x8b [firewire_core]
 [<c1048196>] ? check_usage_backwards+0x80/0xb0
 [<c100af56>] ? save_stack_trace+0x1d/0x3b
 [<c108331c>] ? cache_alloc_debugcheck_after+0x58/0x1ee
 [<f84a3934>] read_rom+0x41/0x4f [firewire_core]
 [<f84a3a90>] read_config_rom+0x57/0x32e [firewire_core]
 [<c1022e3b>] ? finish_task_switch+0x52/0x93
 [<f84a4349>] fw_device_init+0x1b/0x25d [firewire_core]
 [<c1036b61>] ? worker_thread+0x123/0x242
 [<c1036ba8>] worker_thread+0x16a/0x242
 [<c1036b61>] ? worker_thread+0x123/0x242
 [<f84a432e>] ? fw_device_init+0x0/0x25d [firewire_core]
 [<c1039dad>] ? autoremove_wake_function+0x0/0x33
 [<c1036a3e>] ? worker_thread+0x0/0x242
 [<c1039add>] kthread+0x61/0x66
 [<c1039a7c>] ? kthread+0x0/0x66
 [<c1002d7a>] kernel_thread_helper+0x6/0x1a
---[ end trace 85be3ed6714c0728 ]---
firewire_core: created device fw0: GUID 0017f2fffe66fb80, S400
ODEBUG: object is on stack, but not annotated
------------[ cut here ]------------
WARNING: at lib/debugobjects.c:292 __debug_object_init+0x256/0x2eb()
Hardware name: Macmini1,1
Modules linked in: firewire_ohci firewire_core nfs lockd sunrpc snd_hda_codec_idt snd_hda_intel snd_hda_codec snd_pcm applesmc led_class snd_timer i2c_i801 rtc input_polldev snd sg sky2 snd_page_alloc thermal
Pid: 9, comm: events/0 Tainted: G        W  2.6.34-rc5 #5
Call Trace:
 [<c102874d>] warn_slowpath_common+0x60/0x90
 [<c102878a>] warn_slowpath_null+0xd/0x10
 [<c10f7de5>] __debug_object_init+0x256/0x2eb
 [<c10f7ea5>] debug_object_init+0x13/0x16
 [<c1031849>] init_timer_key+0x16/0x47
 [<f84a61e9>] fw_send_request+0xcc/0x224 [firewire_core]
 [<f84a63a6>] fw_run_transaction+0x65/0x99 [firewire_core]
 [<f84a60f7>] ? transaction_callback+0x0/0x26 [firewire_core]
 [<f84a5e4d>] ? split_transaction_timeout_callback+0x0/0x8b [firewire_core]
 [<c1049c08>] ? __lock_acquire+0x1473/0x1482
 [<c1049c08>] ? __lock_acquire+0x1473/0x1482
 [<f84a4811>] manage_channel+0x97/0x106 [firewire_core]
 [<f84a48ef>] fw_iso_resource_manage+0x6f/0x1de [firewire_core]
 [<f84a153f>] fw_card_bm_work+0x2bb/0x308 [firewire_core]
 [<c1036ba8>] worker_thread+0x16a/0x242
 [<c1036b61>] ? worker_thread+0x123/0x242
 [<f84a1284>] ? fw_card_bm_work+0x0/0x308 [firewire_core]
 [<c1039dad>] ? autoremove_wake_function+0x0/0x33
 [<c1036a3e>] ? worker_thread+0x0/0x242
 [<c1039add>] kthread+0x61/0x66
 [<c1039a7c>] ? kthread+0x0/0x66
 [<c1002d7a>] kernel_thread_helper+0x6/0x1a
---[ end trace 85be3ed6714c0729 ]---
ODEBUG: object is on stack, but not annotated
------------[ cut here ]------------
WARNING: at lib/debugobjects.c:292 __debug_object_init+0x256/0x2eb()
Hardware name: Macmini1,1
Modules linked in: firewire_ohci firewire_core nfs lockd sunrpc snd_hda_codec_idt snd_hda_intel snd_hda_codec snd_pcm applesmc led_class snd_timer i2c_i801 rtc input_polldev snd sg sky2 snd_page_alloc thermal
Pid: 9, comm: events/0 Tainted: G        W  2.6.34-rc5 #5
Call Trace:
 [<c102874d>] warn_slowpath_common+0x60/0x90
 [<c102878a>] warn_slowpath_null+0xd/0x10
 [<c10f7de5>] __debug_object_init+0x256/0x2eb
 [<c10f7ea5>] debug_object_init+0x13/0x16
 [<c1031849>] init_timer_key+0x16/0x47
 [<f84a61e9>] fw_send_request+0xcc/0x224 [firewire_core]
 [<f84a63a6>] fw_run_transaction+0x65/0x99 [firewire_core]
 [<f84a60f7>] ? transaction_callback+0x0/0x26 [firewire_core]
 [<f84a5e4d>] ? split_transaction_timeout_callback+0x0/0x8b [firewire_core]
 [<f84a60f7>] ? transaction_callback+0x0/0x26 [firewire_core]
 [<f84a4811>] ? manage_channel+0x97/0x106 [firewire_core]
 [<f84a39a9>] set_broadcast_channel+0x67/0xdf [firewire_core]
 [<f84a3a21>] ? fw_device_set_broadcast_channel+0x0/0x18 [firewire_core]
 [<f84a3a35>] fw_device_set_broadcast_channel+0x14/0x18 [firewire_core]
 [<c118d619>] device_for_each_child+0x2a/0x54
 [<f84a155f>] fw_card_bm_work+0x2db/0x308 [firewire_core]
 [<c1036ba8>] worker_thread+0x16a/0x242
 [<c1036b61>] ? worker_thread+0x123/0x242
 [<f84a1284>] ? fw_card_bm_work+0x0/0x308 [firewire_core]
 [<c1039dad>] ? autoremove_wake_function+0x0/0x33
 [<c1036a3e>] ? worker_thread+0x0/0x242
 [<c1039add>] kthread+0x61/0x66
 [<c1039a7c>] ? kthread+0x0/0x66
 [<c1002d7a>] kernel_thread_helper+0x6/0x1a
---[ end trace 85be3ed6714c072a ]---
firewire_core: phy config: card 0, new root=ffc1, gap_count=5
firewire_core: created device fw1: GUID 008088030960484b, S100
firewire_core: phy config: card 0, new root=ffc1, gap_count=5
firewire_core: created device fw1: GUID 081443610263186c, S400
ODEBUG: object is on stack, but not annotated
------------[ cut here ]------------
WARNING: at lib/debugobjects.c:292 __debug_object_init+0x256/0x2eb()
Hardware name: Macmini1,1
Modules linked in: firewire_ohci firewire_core nfs lockd sunrpc snd_hda_codec_idt snd_hda_intel snd_hda_codec snd_pcm applesmc led_class snd_timer i2c_i801 rtc input_polldev snd sg sky2 snd_page_alloc thermal
Pid: 10, comm: events/1 Tainted: G        W  2.6.34-rc5 #5
Call Trace:
 [<c102874d>] warn_slowpath_common+0x60/0x90
 [<c102878a>] warn_slowpath_null+0xd/0x10
 [<c10f7de5>] __debug_object_init+0x256/0x2eb
 [<c10f7ea5>] debug_object_init+0x13/0x16
 [<c1031849>] init_timer_key+0x16/0x47
 [<f84a61e9>] fw_send_request+0xcc/0x224 [firewire_core]
 [<f84a63a6>] fw_run_transaction+0x65/0x99 [firewire_core]
 [<f84a60f7>] ? transaction_callback+0x0/0x26 [firewire_core]
 [<f84a5e4d>] ? split_transaction_timeout_callback+0x0/0x8b [firewire_core]
 [<c1049c08>] ? __lock_acquire+0x1473/0x1482
 [<c1049c08>] ? __lock_acquire+0x1473/0x1482
 [<f84a4811>] manage_channel+0x97/0x106 [firewire_core]
 [<f84a48ef>] fw_iso_resource_manage+0x6f/0x1de [firewire_core]
 [<f84a2404>] iso_resource_work+0xc8/0x219 [firewire_core]
 [<c1006b61>] ? alternatives_smp_switch+0x4b/0x175
 [<c1036ba8>] worker_thread+0x16a/0x242
 [<c1036b61>] ? worker_thread+0x123/0x242
 [<f84a233c>] ? iso_resource_work+0x0/0x219 [firewire_core]
 [<c1039dad>] ? autoremove_wake_function+0x0/0x33
 [<c1036a3e>] ? worker_thread+0x0/0x242
 [<c1039add>] kthread+0x61/0x66
 [<c1039a7c>] ? kthread+0x0/0x66
 [<c1002d7a>] kernel_thread_helper+0x6/0x1a
---[ end trace 85be3ed6714c072b ]---

-- 
Stefan Richter
-=====-==-=- -=-- ==-==
http://arcgraph.de/sr/




