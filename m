Message-ID: <1038597723.3de7be5bbf03a@62.49.7.243>
From: Christopher Moore <chris@localhost>
Subject: OOPS - Kernel 2.4.19 ( stock) ieee1394 rev 694 - repeatable
MIME-Version: 1.0
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Fri Nov 29 11:23:01 2002
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Content-Disposition: inline
List-Id: <linux1394-devel.lists.sourceforge.net>
To: linux1394-devel@lists.sourceforge.net


Hi, 

I have a repeatable OOPS. It seems to be when the sbp2 
module exits after a failed write to a tape drive. 
The interesting bit is: 
ieee1394: sbp2: Logged out of SBP-2 device 
ieee1394: sbp2: sbp2_module_exit: couldn't unregister 
scsi driver 
st0: Error 10000 (sugg. bt 0x0, driver bt 0x0, host bt 
0x1). 

Can any of the maintainers see whether this is an 1394 
or SCSI problem? 

I can repeat this oops and post a full ksymoops, if that 
would be useful. 
I'm using a stock 2.4.19 kernel and ieee1394 Revision 
694. 

There follows a snip from log/messages. 
Regards, Chris. 

SBP-2 module load options: 
- Max speed supported: S400 
- Max sectors per I/O supported: 255 
- Serialized I/O (debug): no 
- Exclusive login: yes 
Vendor: ECRIX Model: VXA-1 Rev: 2C8C 
Type: Sequential-Access ANSI SCSI 
revision: 02 
Attached scsi tape st0 at scsi0, channel 0, id 0, lun 0 
st0: Block limits 1 - 245760 bytes. 
st0: Error with sense data: Current st09:00: sense key 
Not Ready 
Additional sense indicates Logical unit is in process of 
becoming ready 
st0: Error with sense data: Current st09:00: sense key 
Not Ready 
Additional sense indicates Logical unit is in process of 
becoming ready 
st0: Error on write filemark. 
ieee1394: sbp2: Logged out of SBP-2 device 
ieee1394: sbp2: sbp2_module_exit: couldn't unregister 
scsi driver 
st0: Error 10000 (sugg. bt 0x0, driver bt 0x0, host bt 
0x1). 
printing eip: 
c01a03c2 
Oops: 0000 
CPU: 0 
EIP: 0010:[st_release+106/140] Not tainted 
EFLAGS: 00010246 
eax: d00df360 ebx: ca27f800 ecx: c9a2e000 edx: 
00000292 
esi: cdce6be0 edi: cf7ee320 ebp: cddbfde0 esp: 
c9a2ff70 
ds: 0018 es: 0018 ss: 0018 

Process mt (pid: 1696, stackpage=c9a2f000) 
Stack: ca5e5de0 c0133cc4 cdce6be0 ca5e5de0 
ca5e5de0 fffffffb cf748380 bffffb5 
8 
c0132d15 ca5e5de0 cf748380 ca5e5de0 cf748380 
ca5e5de0 00000003 0804b6b 
0 
c0132d63 ca5e5de0 cf748380 c9a2e000 c0108663 
00000003 40107a07 0000000 
2 
Call Trace: [fput+76/208] [filp_close+89/100] 
[sys_close+67/84] [system_ca 
ll+47/52] 

Code: 8b 40 04 85 c0 74 17 ff 48 10 8b 43 04 8b 40 14 
8b 40 28 8b 
Nov 28 01:48:49 igaware kernel: <7>ieee1394: Device 
removed: Node[00:1023] G 
UID[00d016000000e050] [ECRIX ] 





