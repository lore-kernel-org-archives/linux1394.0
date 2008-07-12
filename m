Date: Sat, 12 Jul 2008 14:17:15 +0200 (CEST)
From: Stefan Richter <stefanr@s5r6.in-berlin.de>
Subject: fw-sbp2: reference underflow during driver binding/ unbinding
Message-ID: <tkrat.32ef2a87c9f07b4e@s5r6.in-berlin.de>
MIME-Version: 1.0
Content-Type: TEXT/PLAIN; CHARSET=us-ascii
Content-Transfer-Encoding: 8bit
Content-Disposition: INLINE
List-Id: <linux1394-devel.lists.sourceforge.net>
To: linux1394-devel@lists.sourceforge.net

Hi list,

here is a strange bug which happened during some messing around with
module unloading and reloading while I had a DViCO Momobay CX-1
attached.  This has a tendency to reject login after "modprobe -r
firewire-ohci"... "modprobe firewire-ohci" with access denied status.

When I got such a failure, I unbound and rebound fw-sbp2 to the fw_unit
device within a few seconds and got the following WARNING and BUG:


# device probing during boot

Jul 12 13:22:31 mini firewire_ohci: Added fw-ohci device 0000:03:03.0, OHCI version 1.0
Jul 12 13:22:31 mini firewire_core: created device fw0: GUID 0017f2fffe66fb80, S400
Jul 12 13:22:31 mini firewire_core: created device fw1: GUID 0001041010004beb, S400
Jul 12 13:22:31 mini firewire_core: phy config: card 0, new root=ffc3, gap_count=8
Jul 12 13:22:31 mini scsi2 : SBP-2 IEEE-1394
Jul 12 13:22:31 mini firewire_sbp2: Workarounds for fw1.0: 0x26 (firmware_revision 0x002800, model_id 0x001010)
Jul 12 13:22:31 mini firewire_sbp2: fw1.0: logged in to LUN 0000 (0 retries)
Jul 12 13:22:31 mini scsi 2:0:0:0: Direct-Access     "DViCO"  MOMOBAY CX-1     REV2 PQ: 0 ANSI: 0
Jul 12 13:22:31 mini sd 2:0:0:0: [sdb] 156301488 512-byte hardware sectors (80026 MB)
Jul 12 13:22:31 mini sd 2:0:0:0: [sdb] Write Protect is off
Jul 12 13:22:31 mini sd 2:0:0:0: [sdb] Mode Sense: 10 00 00 00
Jul 12 13:22:31 mini sd 2:0:0:0: [sdb] Assuming drive cache: write through
Jul 12 13:22:31 mini sd 2:0:0:0: [sdb] 156301488 512-byte hardware sectors (80026 MB)
Jul 12 13:22:31 mini sd 2:0:0:0: [sdb] Write Protect is off
Jul 12 13:22:31 mini sd 2:0:0:0: [sdb] Mode Sense: 10 00 00 00
Jul 12 13:22:31 mini sd 2:0:0:0: [sdb] Assuming drive cache: write through
Jul 12 13:22:31 mini sdb: [mac] sdb1 sdb2 sdb3 sdb4
Jul 12 13:22:31 mini sd 2:0:0:0: [sdb] Attached SCSI disk
Jul 12 13:22:31 mini sd 2:0:0:0: Attached scsi generic sg1 type 0

# modprobe -r firewire-ohci

Jul 12 13:23:20 mini firewire_ohci: failed to set phy reg bits.
Jul 12 13:23:21 mini sd 2:0:0:0: [sdb] Stopping disk
Jul 12 13:23:21 mini sd 2:0:0:0: [sdb] START_STOP FAILED
Jul 12 13:23:21 mini sd 2:0:0:0: [sdb] Result: hostbyte=DID_BUS_BUSY driverbyte=DRIVER_OK,SUGGEST_OK
Jul 12 13:23:21 mini firewire_sbp2: released fw1.0, target 2:0:0
Jul 12 13:23:21 mini ACPI: PCI interrupt for device 0000:03:03.0 disabled
Jul 12 13:23:21 mini firewire_ohci: Removed fw-ohci device.

# modprobe firewire-ohci

Jul 12 13:23:35 mini ACPI: PCI Interrupt 0000:03:03.0[A] -> GSI 19 (level, low) -> IRQ 19
Jul 12 13:23:35 mini firewire_ohci: Added fw-ohci device 0000:03:03.0, OHCI version 1.0
Jul 12 13:23:36 mini firewire_core: created device fw0: GUID 0017f2fffe66fb80, S400
Jul 12 13:23:36 mini scsi3 : SBP-2 IEEE-1394
Jul 12 13:23:36 mini firewire_sbp2: Workarounds for fw1.0: 0x26 (firmware_revision 0x002800, model_id 0x001010)
Jul 12 13:23:36 mini firewire_core: created device fw1: GUID 0001041010004beb, S400
Jul 12 13:23:36 mini firewire_core: phy config: card 1, new root=ffc3, gap_count=8
Jul 12 13:23:36 mini firewire_sbp2: fw1.0: error status: 0:4
Jul 12 13:23:36 mini firewire_sbp2: fw1.0: error status: 0:4
Jul 12 13:23:36 mini firewire_sbp2: fw1.0: error status: 0:4
Jul 12 13:23:37 mini firewire_sbp2: fw1.0: error status: 0:4
Jul 12 13:23:37 mini firewire_sbp2: fw1.0: logged in to LUN 0000 (3 retries)
Jul 12 13:23:37 mini scsi 3:0:0:0: Direct-Access     "DViCO"  MOMOBAY CX-1     REV2 PQ: 0 ANSI: 0
Jul 12 13:23:37 mini sd 3:0:0:0: [sdb] 156301488 512-byte hardware sectors (80026 MB)
Jul 12 13:23:37 mini sd 3:0:0:0: [sdb] Write Protect is off
Jul 12 13:23:37 mini sd 3:0:0:0: [sdb] Mode Sense: 10 00 00 00
Jul 12 13:23:37 mini sd 3:0:0:0: [sdb] Assuming drive cache: write through
Jul 12 13:23:37 mini sd 3:0:0:0: [sdb] 156301488 512-byte hardware sectors (80026 MB)
Jul 12 13:23:37 mini sd 3:0:0:0: [sdb] Write Protect is off
Jul 12 13:23:37 mini sd 3:0:0:0: [sdb] Mode Sense: 10 00 00 00
Jul 12 13:23:37 mini sd 3:0:0:0: [sdb] Assuming drive cache: write through
Jul 12 13:23:37 mini sdb: [mac] sdb1 sdb2 sdb3 sdb4
Jul 12 13:23:37 mini sd 3:0:0:0: [sdb] Attached SCSI disk
Jul 12 13:23:37 mini sd 3:0:0:0: Attached scsi generic sg1 type 0

# modprobe -r firewire-ohci

Jul 12 13:24:14 mini firewire_ohci: failed to set phy reg bits.
Jul 12 13:24:14 mini sd 3:0:0:0: [sdb] Stopping disk
Jul 12 13:24:14 mini sd 3:0:0:0: [sdb] START_STOP FAILED
Jul 12 13:24:14 mini sd 3:0:0:0: [sdb] Result: hostbyte=DID_BUS_BUSY driverbyte=DRIVER_OK,SUGGEST_OK
Jul 12 13:24:14 mini firewire_sbp2: released fw1.0, target 3:0:0
Jul 12 13:24:14 mini ACPI: PCI interrupt for device 0000:03:03.0 disabled
Jul 12 13:24:14 mini firewire_ohci: Removed fw-ohci device.

# modprobe firewire-ohci

Jul 12 13:24:18 mini ACPI: PCI Interrupt 0000:03:03.0[A] -> GSI 19 (level, low) -> IRQ 19
Jul 12 13:24:18 mini firewire_ohci: Added fw-ohci device 0000:03:03.0, OHCI version 1.0
Jul 12 13:24:18 mini firewire_core: created device fw0: GUID 0017f2fffe66fb80, S400
Jul 12 13:24:18 mini scsi4 : SBP-2 IEEE-1394
Jul 12 13:24:18 mini firewire_sbp2: Workarounds for fw1.0: 0x26 (firmware_revision 0x002800, model_id 0x001010)
Jul 12 13:24:18 mini firewire_core: created device fw1: GUID 0001041010004beb, S400
Jul 12 13:24:18 mini firewire_core: phy config: card 2, new root=ffc3, gap_count=8
Jul 12 13:24:18 mini firewire_sbp2: fw1.0: error status: 0:4
Jul 12 13:24:19 mini firewire_sbp2: fw1.0: error status: 0:4
Jul 12 13:24:19 mini firewire_sbp2: fw1.0: error status: 0:4
Jul 12 13:24:19 mini firewire_sbp2: fw1.0: error status: 0:4
Jul 12 13:24:19 mini firewire_sbp2: fw1.0: error status: 0:4
Jul 12 13:24:19 mini firewire_sbp2: fw1.0: error status: 0:4
Jul 12 13:24:20 mini firewire_sbp2: fw1.0: error status: 0:4
Jul 12 13:24:20 mini firewire_sbp2: fw1.0: failed to login to LUN 0000

# echo -n fw1.0 > /sys/module/firewire_sbp2/drivers/firewire\:sbp2/unbind

Jul 12 13:25:19 mini firewire_sbp2: fw1.0: orb reply timed out, rcode=0x11
Jul 12 13:25:19 mini firewire_sbp2: released fw1.0, target 4:0:0

# echo -n fw1.0 > /sys/module/firewire_sbp2/drivers/firewire\:sbp2/bind

Jul 12 13:25:25 mini scsi5 : SBP-2 IEEE-1394
Jul 12 13:25:25 mini firewire_sbp2: Workarounds for fw1.0: 0x26 (firmware_revision 0x002800, model_id 0x001010)
Jul 12 13:25:25 mini firewire_sbp2: fw1.0: logged in to LUN 0000 (0 retries)
Jul 12 13:25:25 mini scsi 5:0:0:0: Direct-Access     "DViCO"  MOMOBAY CX-1     REV2 PQ: 0 ANSI: 0
Jul 12 13:25:25 mini sd 5:0:0:0: [sdb] 156301488 512-byte hardware sectors (80026 MB)
Jul 12 13:25:25 mini sd 5:0:0:0: [sdb] Write Protect is off
Jul 12 13:25:25 mini sd 5:0:0:0: [sdb] Mode Sense: 10 00 00 00
Jul 12 13:25:25 mini sd 5:0:0:0: [sdb] Assuming drive cache: write through
Jul 12 13:25:25 mini sd 5:0:0:0: [sdb] 156301488 512-byte hardware sectors (80026 MB)
Jul 12 13:25:25 mini sd 5:0:0:0: [sdb] Write Protect is off
Jul 12 13:25:25 mini sd 5:0:0:0: [sdb] Mode Sense: 10 00 00 00
Jul 12 13:25:25 mini sd 5:0:0:0: [sdb] Assuming drive cache: write through
Jul 12 13:25:25 mini sdb: [mac] sdb1 sdb2 sdb3 sdb4
Jul 12 13:25:25 mini sd 5:0:0:0: [sdb] Attached SCSI disk
Jul 12 13:25:25 mini sd 5:0:0:0: Attached scsi generic sg1 type 0
Jul 12 13:25:25 mini sd 5:0:0:0: [sdb] Stopping disk
Jul 12 13:25:25 mini ------------[ cut here ]------------
Jul 12 13:25:25 mini WARNING: at lib/kref.c:43 kref_get+0x1a/0x1f()
Jul 12 13:25:25 mini firewire_sbp2: released fw1.0, target 5:0:0
Jul 12 13:25:25 mini Modules linked in: firewire_ohci i915 drm cpufreq_ondemand acpi_cpufreq freq_table applesmc led_class input_polldev coretemp eeprom snd_seq_oss snd_seq_midi_event snd_seq snd_seq_device snd_pcm_oss snd_mixer_oss firewire_sbp2 sky2 snd_hda_intel snd_pcm snd_timer firewire_core crc_itu_t snd thermal rtc i2c_i801 sg button processor snd_page_alloc [last unloaded: firewire_ohci]
Jul 12 13:25:25 mini Pid: 3874, comm: bash Not tainted 2.6.26-rc9 #5
Jul 12 13:25:25 mini 
Jul 12 13:25:25 mini Call Trace:
Jul 12 13:25:25 mini [<ffffffff8022c168>] warn_on_slowpath+0x51/0x7a
Jul 12 13:25:25 mini [<ffffffff8041814f>] thread_return+0x9a/0xbf
Jul 12 13:25:25 mini [<ffffffff80222db2>] __wake_up_common+0x41/0x74
Jul 12 13:25:25 mini [<ffffffff80223405>] __wake_up+0x38/0x4f
Jul 12 13:25:25 mini [<ffffffff8041820a>] preempt_schedule+0x36/0x4a
Jul 12 13:25:25 mini [<ffffffff8023b5ce>] queue_work+0x71/0x7d
Jul 12 13:25:26 mini [<ffffffff802edcc0>] kref_get+0x1a/0x1f
Jul 12 13:25:26 mini [<ffffffffa008d86c>] :firewire_sbp2:sbp2_probe+0x2f4/0x34d
Jul 12 13:25:26 mini [<ffffffff802c01ca>] sysfs_create_link+0xc7/0x115
Jul 12 13:25:26 mini [<ffffffff80351667>] driver_probe_device+0xd7/0x164
Jul 12 13:25:26 mini [<ffffffff80350bee>] driver_bind+0x6e/0xc0
Jul 12 13:25:26 mini [<ffffffff802beb38>] sysfs_write_file+0xd7/0x115
Jul 12 13:25:26 mini [<ffffffff8027c047>] vfs_write+0xad/0x136
Jul 12 13:25:26 mini [<ffffffff8027c586>] sys_write+0x45/0x6e
Jul 12 13:25:26 mini login[3819]: pam_unix(login:session): session closed for user root
Jul 12 13:25:25 mini scsi_id[3990]: scsi_id: unable to access '/devices/pci0000:00/0000:00:1e.0/0000:03:03.0/fw1/fw1.0/host5/target5:0:0/5:0:0:0/block/sdb'
Jul 12 13:25:26 mini [<ffffffff8027b3a9>] sys_close+0x2b/0xd5
Jul 12 13:25:26 mini [<ffffffff8020b10b>] system_call_after_swapgs+0x7b/0x80
Jul 12 13:25:26 mini 
Jul 12 13:25:26 mini ---[ end trace 45ed6606372105ab ]---
Jul 12 13:25:26 mini BUG: unable to handle kernel paging request at ffff8100709fd8b0
Jul 12 13:25:26 mini IP: [<ffffffff802edcc0>] kref_get+0x1a/0x1f
Jul 12 13:25:26 mini PGD 8063 PUD a063 PMD 70e01163 PTE 80000000709fd160
Jul 12 13:25:26 mini Oops: 0002 [1] PREEMPT SMP DEBUG_PAGEALLOC
Jul 12 13:25:26 mini CPU 0 
Jul 12 13:25:26 mini Modules linked in: firewire_ohci i915 drm cpufreq_ondemand acpi_cpufreq freq_table applesmc led_class input_polldev coretemp eeprom snd_seq_oss snd_seq_midi_event snd_seq snd_seq_device snd_pcm_oss snd_mixer_oss firewire_sbp2 sky2 snd_hda_intel snd_pcm snd_timer firewire_core crc_itu_t snd thermal rtc i2c_i801 sg button processor snd_page_alloc [last unloaded: firewire_ohci]
Jul 12 13:25:26 mini Pid: 3874, comm: bash Tainted: G        W 2.6.26-rc9 #5
Jul 12 13:25:26 mini RIP: 0010:[<ffffffff802edcc0>]  [<ffffffff802edcc0>] kref_get+0x1a/0x1f
Jul 12 13:25:26 mini RSP: 0018:ffff8100709a3dd8  EFLAGS: 00010286
Jul 12 13:25:26 mini RAX: 0000000000000028 RBX: ffff8100709fd8b0 RCX: ffffffff805d0d20
Jul 12 13:25:26 mini RDX: 0000000000002d2c RSI: 0000000000000001 RDI: 0000000000000001
Jul 12 13:25:26 mini RBP: 0000000000000026 R08: 0000000000000001 R09: ffffffff80241922
Jul 12 13:25:26 mini R10: 0000000000000000 R11: 0000000000000000 R12: ffff8100709fd8b0
Jul 12 13:25:26 mini R13: 0000000000002800 R14: 0000000000001010 R15: ffff8100709fd8c8
Jul 12 13:25:26 mini FS:  00007fd00aa706f0(0000) GS:ffffffff80563000(0000) knlGS:0000000000000000
Jul 12 13:25:26 mini CS:  0010 DS: 0000 ES: 0000 CR0: 000000008005003b
Jul 12 13:25:26 mini CR2: ffff8100709fd8b0 CR3: 000000007d4d5000 CR4: 00000000000006e0
Jul 12 13:25:26 mini DR0: 0000000000000000 DR1: 0000000000000000 DR2: 0000000000000000
Jul 12 13:25:26 mini DR3: 0000000000000000 DR6: 00000000ffff0ff0 DR7: 0000000000000400
Jul 12 13:25:26 mini Process bash (pid: 3874, threadinfo ffff8100709a2000, task ffff81007bb92580)
Jul 12 13:25:26 mini Stack:  ffff81007a888ef0 ffffffffa008d86c 0000000000000005 ffffffff802c01ca
Jul 12 13:25:26 mini ffff81007a512dd0 ffff81006e75fc18 ffff81007a493518 ffff81007a493514
Jul 12 13:25:26 mini ffff81007a493518 000000000004240b ffff81007b87ebf0 ffff81007b87ebf0
Jul 12 13:25:26 mini Call Trace:
Jul 12 13:25:26 mini [<ffffffffa008d86c>] ? :firewire_sbp2:sbp2_probe+0x2f4/0x34d
Jul 12 13:25:26 mini [<ffffffff802c01ca>] ? sysfs_create_link+0xc7/0x115
Jul 12 13:25:26 mini [<ffffffff80351667>] ? driver_probe_device+0xd7/0x164
Jul 12 13:25:26 mini [<ffffffff80350bee>] ? driver_bind+0x6e/0xc0
Jul 12 13:25:26 mini [<ffffffff802beb38>] ? sysfs_write_file+0xd7/0x115
Jul 12 13:25:26 mini [<ffffffff8027c047>] ? vfs_write+0xad/0x136
Jul 12 13:25:26 mini [<ffffffff8027c586>] ? sys_write+0x45/0x6e
Jul 12 13:25:26 mini [<ffffffff8027b3a9>] ? sys_close+0x2b/0xd5
Jul 12 13:25:26 mini [<ffffffff8020b10b>] ? system_call_after_swapgs+0x7b/0x80
Jul 12 13:25:26 mini 
Jul 12 13:25:26 mini 
Jul 12 13:25:26 mini Code: 0a 48 89 df ff d5 ba 01 00 00 00 89 d0 5a 5b 5d c3 53 83 3f 00 48 89 fb 75 11 be 2b 00 00 00 48 c7 c7 93 7c 4e 80 e8 57 e4 f3 ff <f0> ff 03 5b c3 c7 07 01 00 00 00 0f ae f0 c3 90 66 83 7f 0a 00 
Jul 12 13:25:26 mini RIP  [<ffffffff802edcc0>] kref_get+0x1a/0x1f
Jul 12 13:25:26 mini RSP <ffff8100709a3dd8>
Jul 12 13:25:26 mini CR2: ffff8100709fd8b0
Jul 12 13:25:26 mini ---[ end trace 45ed6606372105ab ]---
Jul 12 13:25:26 mini BUG: sleeping function called from invalid context at kernel/rwsem.c:21
Jul 12 13:25:26 mini in_atomic():0, irqs_disabled():1
Jul 12 13:25:26 mini INFO: lockdep is turned off.
Jul 12 13:25:26 mini Pid: 3874, comm: bash Tainted: G      D W 2.6.26-rc9 #5
Jul 12 13:25:26 mini 
Jul 12 13:25:26 mini Call Trace:
Jul 12 13:25:26 mini [<ffffffff8041905f>] down_read+0x15/0x3b
Jul 12 13:25:26 mini [<ffffffff8022db36>] exit_mm+0x2b/0xe9
Jul 12 13:25:26 mini [<ffffffff8022f17e>] do_exit+0x224/0x60e
Jul 12 13:25:26 mini [<ffffffff8020c417>] oops_begin+0x0/0x8b
Jul 12 13:25:26 mini [<ffffffff8021dcbc>] do_page_fault+0x716/0x7d2
Jul 12 13:25:26 mini [<ffffffff8041a62d>] error_exit+0x0/0x9a
Jul 12 13:25:26 mini [<ffffffff80241922>] down_trylock+0xe/0x2c
Jul 12 13:25:26 mini [<ffffffff802edcc0>] kref_get+0x1a/0x1f
Jul 12 13:25:26 mini [<ffffffff802edcc0>] kref_get+0x1a/0x1f
Jul 12 13:25:26 mini [<ffffffffa008d86c>] :firewire_sbp2:sbp2_probe+0x2f4/0x34d
Jul 12 13:25:26 mini [<ffffffff802c01ca>] sysfs_create_link+0xc7/0x115
Jul 12 13:25:26 mini [<ffffffff80351667>] driver_probe_device+0xd7/0x164
Jul 12 13:25:26 mini [<ffffffff80350bee>] driver_bind+0x6e/0xc0
Jul 12 13:25:26 mini [<ffffffff802beb38>] sysfs_write_file+0xd7/0x115
Jul 12 13:25:26 mini [<ffffffff8027c047>] vfs_write+0xad/0x136
Jul 12 13:25:26 mini [<ffffffff8027c586>] sys_write+0x45/0x6e
Jul 12 13:25:26 mini [<ffffffff8027b3a9>] sys_close+0x2b/0xd5
Jul 12 13:25:26 mini [<ffffffff8020b10b>] system_call_after_swapgs+0x7b/0x80
Jul 12 13:25:26 mini 


Right now I'm not sure what really happened here.  Maybe it revolves
around the fact that fw-sbp2's workqueue thread may deal with an fw_unit
even after it was unbound from the fw_unit.device.  But which of
sbp2_probe()'s kref_get()s did encounter the reference underflow here,
and why?

I couldn't repeat the bug in another brief session in which I only used
unbind and bind in more or less quick succession but did not provoke a
0:4 login failure.  So it's likely that a failure path drops one
reference too many.  Anyway, the author of that bug is likely me...
-- 
Stefan Richter
-=====-==--- -=== -==--
http://arcgraph.de/sr/




