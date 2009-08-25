Date: 25 Aug 2009 18:06:05 +0100
From: "J.I. Cameron" <jic23@cam.ac.uk>
Subject: Re: Ricoh R5C832, any known problems with new stack?
Message-ID: <Prayer.1.3.1.0908251806050.31621@hermes-2.csi.cam.ac.uk>
In-Reply-To: <4A94190D.7030006@cam.ac.uk>
References: <4A7C34A6.3030306@s5r6.in-berlin.de>
	<4A7CB515.9080802@s5r6.in-berlin.de> <4A9405B2.5030606@cam.ac.uk>
	<4A9411A4.7070100@s5r6.in-berlin.de> <4A941500.7020209@cam.ac.uk>
	<4A94190D.7030006@cam.ac.uk>
Mime-Version: 1.0
Sender: "J.I. Cameron" <jic23@hermes.cam.ac.uk>
Content-Type: text/plain; format=flowed; charset=ISO-8859-1
Content-Transfer-Encoding: 8bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Jonathan Cameron <jic23@cam.ac.uk>
Cc: Stefan Richter <stefanr@s5r6.in-berlin.de>, linux1394-devel@lists.sourceforge.net

On Aug 25 2009, Jonathan Cameron wrote:

>Jonathan Cameron wrote:
>> Stefan Richter wrote:
>>> Jonathan Cameron wrote:
>>>> I'm never getting any frames whatsoever from this one.
>>> # echo 4 > /sys/module/firewire_ohci/parameters/debug
>>>
>>> switches interrupt event logging on. Watch the kernel log for "IR" 
>>> events.
>> 
>> Hi Stefan,
>> 
>> Getting lots of
>> 
>> firewire_ohci: IRQ 00000080 IR event
>> 
>> whilst it is trying to get frames.
>> 
>> Nothing else in there after an initial burst on connection.
>> 
>> What should this look like?
>> 
>Curious. Rather different response on a restart.
>
>Now I don't have any IR lines at all, just a lot of
>AT_req and AR_resp.
>
Sorry to everyone for the stream of emails.

Just got an oops. [ 574.087656] BUG: unable to handle kernel NULL pointer 
dereference at (null) [ 574.087662] IP: [<(null)>] (null) [ 574.087665] 
*pde = 00000000 [ 574.087667] Oops: 0000 [#1] SMP [ 574.087670] last sysfs 
file: 
/sys/devices/LNXSYSTM:00/device:00/PNP0C0A:00/power_supply/BAT0/charge_full 
[ 574.087673] Modules linked in: nvidia(P) rfcomm l2cap bluetooth ppdev 
parport_pc lp parport acpi_cpufreq cpufreq_powersave cpufreq_stats 
cpufreq_conservative cpufreq_userspace ext2 coretemp firewire_sbp2 loop 
arc4 ecb uvcvideo iwlagn iwlcore i2c_i801 evdev dell_laptop rfkill dcdbas 
i2c_core videodev v4l1_compat psmouse serio_raw joydev pcspkr mac80211 
iTCO_wdt cfg80211 snd_hda_codec_idt snd_hda_intel video output 
snd_hda_codec snd_hwdep wmi snd_pcm snd_seq intel_agp snd_timer 
snd_seq_device agpgart battery button snd soundcore snd_page_alloc ac 
processor ext3 jbd mbcache sha256_generic aes_i586 aes_generic cbc dm_crypt 
dm_mirror dm_region_hash dm_log dm_snapshot dm_mod ide_cd_mod cdrom 
ide_pci_generic sd_mod crc_t10dif piix ide_core ata_generic ahci libata 
scsi_mod sdhci_pci sdhci ricoh_mmc mmc_core led_class firewire_ohci(-) 
firewire_core crc_itu_t tg3 libphy ehci_hcd uhci_hcd usbcore thermal fan 
thermal_sys [ 574.087740] [ 574.087743] Pid: 3853, comm: coriander Tainted: 
P (2.6.30-trunk-686 #1) XPS M1330 [ 574.087746] EIP: 0060:[<00000000>] 
EFLAGS: 00010286 CPU: 1 [ 574.087752] EIP is at 0x0 [ 574.087754] EAX: 
f68e9600 EBX: 00000008 ECX: f8155422 EDX: f815aa80 [ 574.087756] ESI: 
f623a440 EDI: f567c09c EBP: f6e1b954 ESP: f55ffe20 [ 574.087759] DS: 007b 
ES: 007b FS: 00d8 GS: 0000 SS: 0068 [ 574.087761] Process coriander (pid: 
3853, ti=f55fe000 task=f7122eb0 task.ti=f55fe000) [ 574.087763] Stack: [ 
574.087765] f8153d74 f8155467 00000008 f6320940 f567c09c c018e195 f7021e40 
f6320940 [ 574.087770] 00000000 f70a24c0 00000000 c018b9a8 f70a24c0 
00000007 00000050 c0128553 [ 574.087775] f62db2a0 00000000 00000002 
f7122eb0 00000002 f6be0a84 c0129b64 00000001 [ 574.087781] Call Trace: [ 
574.087784] [<f8153d74>] ? fw_iso_context_destroy+0x7/0x8 [firewire_core] [ 
574.087797] [<f8155467>] ? fw_device_op_release+0x45/0xc9 [firewire_core] [ 
574.087805] [<c018e195>] ? __fput+0xa6/0x135 [ 574.087811] [<c018b9a8>] ? 
filp_close+0x4e/0x54 [ 574.087815] [<c0128553>] ? 
put_files_struct+0x60/0xa6 [ 574.087819] [<c0129b64>] ? do_exit+0x1a6/0x5b8 
[ 574.087822] [<c0129fd4>] ? do_group_exit+0x5e/0x85 [ 574.087826] 
[<c0131685>] ? get_signal_to_deliver+0x309/0x328 [ 574.087830] [<c0102623>] 
? do_notify_resume+0x64/0x561 [ 574.087834] [<c0139141>] ? 
lock_hrtimer_base+0x15/0x2f [ 574.087838] [<c01391ed>] ? 
hrtimer_try_to_cancel+0x5d/0x64 [ 574.087841] [<c031d722>] ? 
do_nanosleep+0x49/0x78 [ 574.087845] [<c013950f>] ? 
hrtimer_nanosleep+0xc3/0x12d [ 574.087848] [<c0138dad>] ? 
hrtimer_wakeup+0x0/0x18 [ 574.087852] [<c013942b>] ? 
hrtimer_start_range_ns+0xf/0x13 [ 574.087856] [<c01395ba>] ? 
sys_nanosleep+0x41/0x51 [ 574.087859] [<c01031a4>] ? 
work_notifysig+0x13/0x1b [ 574.087862] Code: Bad EIP value. [ 574.087866] 
EIP: [<00000000>] 0x0 SS:ESP 0068:f55ffe20 [ 574.087876] CR2: 
0000000000000000 [ 574.087879] ---[ end trace 3f76addd82fe550f ]--- [ 
574.087881] Fixing recursive fault but reboot is needed!


This was on unplugging the firewire cable during a capture.
May be completely unrelated though to other problems though.

Jonathan





