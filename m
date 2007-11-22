Message-ID: <4745EEB3.9090205@s5r6.in-berlin.de>
Date: Thu, 22 Nov 2007 22:03:47 +0100
From: Stefan Richter <stefanr@s5r6.in-berlin.de>
MIME-Version: 1.0
Subject: Re: External firewire drive dies with "rejecting I/O to offline
	device"
References: <20071112010031.GA28878@thened.net>
In-Reply-To: <20071112010031.GA28878@thened.net>
Content-Type: text/plain; charset=ISO-8859-1
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Alec Berryman <alec@thened.net>
Cc: linux1394-devel@lists.sourceforge.net

Alec Berryman wrote on 2007-11-12:
> I got a Fantom 500GB USB/Firewire external hard drive the other day and
> am having problems with the device dying and rejecting I/O, especially
> under heavy activity.
> 
> I don't have these problems under Windows or FreeBSD doing similar
> tasks, so I don't think it's the firewire card or drive.

Did you test the other OSs on the very same PC?

> I can't tell
> if the drive has a fan, but I see the same behavior when it's cold or
> warm to the touch.  Additionally, if I let the drive spin down, then
> start heavy I/O, I don't see any change in behavior.
> 
> Using either Ubuntu 7.04/feisty's 2.6.20-15 kernel (amd64) and Debian
> testing's 2.6.21 kernel (amd64), which use the old ieee1394/sbp2 combo,
> the device dies and there are messages about "rejecting I/O to dead
> device".  When I `modprobe sbp2 serialize_io=1`, the problem goes away
> and everything works fine.

serialize_io=1 is per se the right thing to do because serilaize_io=0
has several bugs which are visible on some setups.  However, specifying
serialize_io=1 when manually loading sbp2 shouldn't do anything because
that's already the default.  Unless your modprobe.conf contains
different unsafe parameters, which it shouldn't.

> Using Debian testing's 2.6.22-2 kernel (amd64), which uses the new
> firewire_sbp2 module, I see the same die/"rejecting I/O to dead device"
> message that I do under 2.6.20.  Unfortunately, it doesn't have the new
> workarounds option exposed.
> 
> Using a copy of Linus' git tree from yesterday morning (post-2.6.24-rc2)
> with the new firewire_sbp2 module, either with or without workounds=1, I
> get the same sort of errors.  With workarounds=1 it takes more I/O to
> get the drive to die, but it does so repeatably.

I.e. flag 1 of the workaround flags (per-command transfer size
limitation) is not required for this disk.

> I haven't had any problems so far using ieee1394/sbp2 with
> serialize_io=1 on the git kernel.  I've had some problems without
> serialize_io, but they've been hangs, and I'm not sure if it's the
> firewire drivers or some other random breakage.
> 
> The FAQ suggested using the CFQ I/O scheduler; all the kernels I tested
> were using it.

This hint is bogus nowadays.  CFQ appeared to mask out older bugs of
sbp2 for at least one person; respective bugs except for the
serialize_io=0 related ones should have been fixed since.

> Logs from the git kernel using firewire_sbp2 with workarounds=1:
> 
> lspci -v for firewire card (PCI, several years old):
> 00:09.0 FireWire (IEEE 1394): Texas Instruments TSB12LV26 IEEE-1394 Controller (Link) (prog-if 10 [OHCI])
>         Subsystem: Procomp Informatics Ltd Unknown device 8010
>         Flags: bus master, medium devsel, latency 64, IRQ 16
>         Memory at f9800000 (32-bit, non-prefetchable) [size=2K]
>         Memory at f9700000 (32-bit, non-prefetchable) [size=16K]
>         Capabilities: <access denied>
> 
> relevant dmesg output with workarounds=1:
> [   41.058195] firewire_ohci: Added fw-ohci device 0000:00:09.0, OHCI version 1.0
> [   41.080180] firewire_ohci:     Isochronous I/O is not yet implemented for OHCI 1.0 chips.
> [   41.091957] firewire_ohci:     Cameras, audio devices etc. won't work on this controller with this driver version.
> ...
> [   41.553529] firewire_core: created new fw device fw0 (0 config rom retries, S400)
> ...
> [  269.560696] firewire_core: phy config: card 0, new root=ffc1, gap_count=5
> [  269.587595] scsi2 : SBP-2 IEEE-1394
> [  269.587627] firewire_sbp2: Please notify linux1394-devel@lists.sourceforge.net if you need the workarounds parameter for fw1.0
> [  269.587631] firewire_sbp2: Workarounds for fw1.0: 0x3 (firmware_revision 0x000243, model_id 0x000540)
> [  269.587637] firewire_core: created new fw device fw1 (5 config rom retries, S400)
> [  269.589749] firewire_sbp2: logged in to fw1.0 LUN 0000 (0 retries)
> [  269.592273] scsi 2:0:0:0: Direct-Access     DMI      0KLAT80          2.43 PQ: 0 ANSI: 0
> [  269.593053] sd 2:0:0:0: [sdc] 976773168 512-byte hardware sectors (500108 MB)
> [  269.593655] sd 2:0:0:0: [sdc] Write Protect is off
> [  269.593659] sd 2:0:0:0: [sdc] Mode Sense: 10 00 00 00
> [  269.594894] sd 2:0:0:0: [sdc] Write cache: enabled, read cache: enabled, doesn't support DPO or FUA
> [  269.595577] sd 2:0:0:0: [sdc] 976773168 512-byte hardware sectors (500108 MB)
> [  269.596047] sd 2:0:0:0: [sdc] Write Protect is off
> [  269.596051] sd 2:0:0:0: [sdc] Mode Sense: 10 00 00 00
> [  269.597198] sd 2:0:0:0: [sdc] Write cache: enabled, read cache: enabled, doesn't support DPO or FUA
> [  269.597202]  sdc: sdc1
> [  269.609495] sd 2:0:0:0: [sdc] Attached SCSI disk
> [  476.382495] kjournald starting.  Commit interval 5 seconds
> [  476.388669] EXT3 FS on dm-11, internal journal
> [  476.388672] EXT3-fs: recovery complete.
> [  476.396597] EXT3-fs: mounted filesystem with ordered data mode.
> [  555.977493] firewire_core: Unsolicited response (source ffc0, tlabel e)
> [  555.978312] firewire_core: Unsolicited response (source ffc0, tlabel e)
> [  555.978334] firewire_core: Unsolicited response (source ffc0, tlabel e)
> [  932.631975] firewire_sbp2: sbp2_scsi_abort
> [  942.624609] firewire_sbp2: sbp2_scsi_abort
> [  942.624643] sd 2:0:0:0: Device offlined - not ready after error recovery
> [  942.624661] sd 2:0:0:0: [sdc] Result: hostbyte=DID_BUS_BUSY driverbyte=DRIVER_OK,SUGGEST_OK
> [  942.624665] end_request: I/O error, dev sdc, sector 237465735
> [  942.624674] Buffer I/O error on device dm-11, logical block 29683032
> [  942.624676] lost page write due to I/O error on dm-11
> ...
> [  942.624833] sd 2:0:0:0: rejecting I/O to offline device
> [  942.624847] sd 2:0:0:0: rejecting I/O to offline device
> ...

I don't remember to have seen a similar report.  Looks like the SBP-2
bridge chip repeats a response of an already finished transaction.  I
have no idea why; it shouldn't do this.

Since you have Windows, download the Prolific firmware upload utility
and check whether (a) it's a Prolific bridge chip in the enclosure and
if so, (b) whether it has an up-to-date firmware.
-- 
Stefan Richter
-=====-=-=== =-== =-==-
http://arcgraph.de/sr/



