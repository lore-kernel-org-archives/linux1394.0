Subject: oops when plugging in external drive using 2.6.0-test6
From: Ulrich =?ISO-8859-1?Q?M=FCller?= <ulrich.mueller42@web.de>
Message-Id: <1065380966.2775.10.camel@tux>
Mime-Version: 1.0
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Sun Oct  5 12:11:01 2003
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: linux1394-devel@lists.sourceforge.net

I get an oops when plugging my external drive (Datafab MD3A-FW
enclosure, Oxford 911 chipset) to my PC (VIA VT6307 IEEE controller)
using kernel 2.6.0-test6. Same problem with latest SVN code. Always
reproducible. Any ideas?

BR,
Ulrich

ieee1394: Node 0-00:1023 has non-standard ROM format (0 quads), cannot
parse
ieee1394: Node changed: 0-00:1023 -> 0-01:1023
scsi1 : SCSI emulation for IEEE-1394 SBP-2 Devices
ieee1394: sbp2: Logged into SBP-2 device
Slab corruption: start=dc390758, expend=dc3907b7, problemat=dc390788
Last user: [<e08b3127>](free_hpsb_packet+0x2b/0x33 [ieee1394])
Data: ************************************************D5 D6 D6 D6 01 00
00 00 ***************************************A5
Next: 71 F0 2C .27 31 8B E0 71 F0 2C .....................
slab error in check_poison_obj(): cache `hpsb_packet': object was
modified after freeing
Call Trace:
 [<c01397ba>] check_poison_obj+0x100/0x186
 [<c01399d4>] slab_destroy+0x194/0x19c
 [<c013bd97>] reap_timer_fnc+0x132/0x204
 [<c013bc65>] reap_timer_fnc+0x0/0x204
 [<c0123ddf>] run_timer_softirq+0xab/0x167
 [<c011feca>] do_softirq+0x92/0x94
 [<c010c8cd>] do_IRQ+0xd5/0x10d
 [<c0105000>] rest_init+0x0/0x27
 [<c010af80>] common_interrupt+0x18/0x20
 [<c0105000>] rest_init+0x0/0x27
 [<c0108771>] default_idle+0x23/0x26
 [<c01087cf>] cpu_idle+0x2c/0x35
 [<c0358676>] start_kernel+0x168/0x196
 [<c03583ea>] unknown_bootoption+0x0/0xfd





