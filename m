Message-ID: <46995790.6060306@s5r6.in-berlin.de>
Date: Sun, 15 Jul 2007 01:09:04 +0200
From: Stefan Richter <stefanr@s5r6.in-berlin.de>
MIME-Version: 1.0
Subject: Re: "sbp2: aborting sbp2 command" with Prolific PL3507 and
	linux-2.6.21.5
References: <Pine.LNX.4.64.0707150002460.13310@rhama.deepcore.ngn>
In-Reply-To: <Pine.LNX.4.64.0707150002460.13310@rhama.deepcore.ngn>
Content-Type: text/plain; charset=ISO-8859-1
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: "Theodoros V. Kalamatianos" <thkala@gmail.com>
Cc: linux1394-devel@lists.sourceforge.net

Theodoros V. Kalamatianos wrote:
> I recently bought a USB2/IEEE1394 IDE enclosure with the Prolific PL3507 
> chipset (as reported by gscanbus). The problem is that several times it 
> has stopped working. The kernel reports (no debugging enabled, sorry):
> 
> kernel: ieee1394: sbp2: aborting sbp2 command
> kernel: sd 0:0:0:0:
> kernel:         command: Write(10): 2a 00 00 c8 40 41 00 00 04 00
> kernel: ieee1394: sbp2: aborting sbp2 command
> kernel: sd 0:0:0:0:
> kernel:         command: Test Unit Ready: 00 00 00 00 00 00
> kernel: ieee1394: sbp2: reset requested
> kernel: ieee1394: sbp2: generating sbp2 fetch agent reset
> kernel: ieee1394: sbp2: aborting sbp2 command
> kernel: sd 0:0:0:0:
> kernel:         command: Test Unit Ready: 00 00 00 00 00 00
> kernel: sd 0:0:0:0: scsi: Device offlined - not ready after error recovery
> kernel: sd 0:0:0:0: SCSI error: return code = 0x00050000
> kernel: end_request: I/O error, dev sda, sector 13123649
> kernel: Buffer I/O error on device sda1, logical block 6561793
> kernel: lost page write due to I/O error on sda1
> 
> within an interval of 20 seconds and the activity LED on the enclosure 
> blinks about twice per second. A ieee1394 bus reset, either from gscanbus 
> or by unplugging and re-plugging the cable does not help and the enclosure 
> has to be power-cycled to be usable again.

One thing we could try is to do something similar to a power reset in
the sbp2 routine from which the "reset requested" message came from.

I will notify you once I got the time to implement this.  I probably
won't have time during the coming week.

> I read a similar thread about two weeks ago ('PL3507 in daisy-chain - 
> timeouts with disk spinup and "slow" disks'), but my disk breaks during 
> normal operation, rather than after spin-down, although it is usually 
> after several hours/days of operation.

Perhaps a heat problem?

> The system is a Dell D800 laptop (TI 7x10 PCI IEEE1394 controller). The 
> kernel is a vanilla 2.6.21.5 and the only option for sbp2 is 
> serialize_io=1 (isn't that the default, anyway?).

That's the default.  serialize_io=0 would make matters worse.  There are
some more options (see "modinfo sbp2" and
http://lxr.free-electrons.com/source/drivers/ieee1394/sbp2.c?v=2.6.21#100)
but I'm sure they won't help you.

> The same hard disk (Western Digital 2500JB) was used with another chipset 
> (Oxford chipset) with no problems at all. Is there a known workaround for 
> this problem?
> 
> 
> Regards,
> 
> Theodoros Kalamatianos
> 
> 
> PS: Has anyone ever attempted to contact Prolific for this - perhaps to 
> request a firmware update? Should I try it, or will I receive a standard 
> "Linux not supported" answer?
> 
> PS2: How do other OSes deal with this, anyway ?

The FireWire part of the PL3507 behaves badly on other OSs too if it has
older firmwares on it.

If you have a Windows PC, check the firmware version with Prolific's
ROMWriter and if necessary and possible, upload the latest firmware.
http://wiki.linux1394.org/FirmwareDownload
-- 
Stefan Richter
-=====-=-=== -=== -====
http://arcgraph.de/sr/



