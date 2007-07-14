Date: Sun, 15 Jul 2007 00:59:58 +0300 (EEST)
From: "Theodoros V. Kalamatianos" <thkala@gmail.com>
Subject: "sbp2: aborting sbp2 command" with Prolific PL3507 and linux-2.6.21.5
Message-ID: <Pine.LNX.4.64.0707150002460.13310@rhama.deepcore.ngn>
MIME-Version: 1.0
Content-Type: TEXT/PLAIN; charset=US-ASCII; format=flowed
Content-Transfer-Encoding: 8bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: linux1394-devel@lists.sourceforge.net

Hi,

I recently bought a USB2/IEEE1394 IDE enclosure with the Prolific PL3507 
chipset (as reported by gscanbus). The problem is that several times it 
has stopped working. The kernel reports (no debugging enabled, sorry):

kernel: ieee1394: sbp2: aborting sbp2 command
kernel: sd 0:0:0:0:
kernel:         command: Write(10): 2a 00 00 c8 40 41 00 00 04 00
kernel: ieee1394: sbp2: aborting sbp2 command
kernel: sd 0:0:0:0:
kernel:         command: Test Unit Ready: 00 00 00 00 00 00
kernel: ieee1394: sbp2: reset requested
kernel: ieee1394: sbp2: generating sbp2 fetch agent reset
kernel: ieee1394: sbp2: aborting sbp2 command
kernel: sd 0:0:0:0:
kernel:         command: Test Unit Ready: 00 00 00 00 00 00
kernel: sd 0:0:0:0: scsi: Device offlined - not ready after error recovery
kernel: sd 0:0:0:0: SCSI error: return code = 0x00050000
kernel: end_request: I/O error, dev sda, sector 13123649
kernel: Buffer I/O error on device sda1, logical block 6561793
kernel: lost page write due to I/O error on sda1

within an interval of 20 seconds and the activity LED on the enclosure 
blinks about twice per second. A ieee1394 bus reset, either from gscanbus 
or by unplugging and re-plugging the cable does not help and the enclosure 
has to be power-cycled to be usable again.

I read a similar thread about two weeks ago ('PL3507 in daisy-chain - 
timeouts with disk spinup and "slow" disks'), but my disk breaks during 
normal operation, rather than after spin-down, although it is usually 
after several hours/days of operation.

The system is a Dell D800 laptop (TI 7x10 PCI IEEE1394 controller). The 
kernel is a vanilla 2.6.21.5 and the only option for sbp2 is 
serialize_io=1 (isn't that the default, anyway?).

The same hard disk (Western Digital 2500JB) was used with another chipset 
(Oxford chipset) with no problems at all. Is there a known workaround for 
this problem?


Regards,

Theodoros Kalamatianos


PS: Has anyone ever attempted to contact Prolific for this - perhaps to 
request a firmware update? Should I try it, or will I receive a standard 
"Linux not supported" answer?

PS2: How do other OSes deal with this, anyway ?



