From: Laurent Itti <itti@java.usc.edu>
Subject: reset after 55s during long SCSI commands
Message-ID: <Pine.SV4.3.96.1030104213809.18755A-100000@java.usc.edu>
MIME-Version: 1.0
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Sun Jan  5 15:36:02 2003
Content-Type: TEXT/PLAIN; charset="US-ASCII"
Content-Transfer-Encoding: quoted-printable
List-Id: <linux1394-devel.lists.sourceforge.net>
To: linux1394-devel@lists.sourceforge.net

Hi all:

I have been experiencing weird reset conditions after 55 seconds while
trying to execute, over SBP2 and ohci1394, some SCSI commands that were
supposed to take more than 55s to complete.

I am now wondering whether this has nothing to do with SCSI or with the
device, but is some 1394-related timeout that kicks in?  My testing so far
is as follows:

- problems observed while formatting a DVD-RAM (FORMAT_UNIT command that
typically takes one hour to complete) as well as while fixating a DVD-R
(SYNCHRONIZE_CACHE command that takes several minutes)

- on FireWire drives (tested on Toshiba DVD-RAM and Panasonic LF-D310
DVD-RAM/DVD-R combo, both inside some PowerFile 200-disk IEEE1394
jukeboxes), I get a bus/device reset after 55 seconds (see transcripts
below)

- using the same FORMAT_UNIT code on a "true SCSI" (50-pin interface, not
firewire) DVD-RAM works (but it's a Hitachi drive in a JVC 600-disk juke),
so looks like it's not a problem with improper SCSI timeout setting. In
any case, when a SCSI command times out we get SCSI timeout messages that
look totally different from the reset conditions shown below. So the reset
does not seem to be occurring because the SCSI subsystem decides the
command is taking too long.

- formatting the same DVD-RAM under win2k with the Panasonic drive in the
Firewire juke works, so the disk and drive are good.

- more interestingly, there is another mode of operation of FORMAT_UNIT in
which the command returns immediately with success while formatting
continues (when IMMED bit is set). Using that command on the
Firewire/Panasonic drive works, the disk formats, so looks like again the
disk and drive and command are all good (transcripts below)

it could be that:

1) the Panasonic drive does not support formatting in non-IMMED mode

2) something else times out after 55s

- in favor of option (2), fixating a DVD-R disk also resets after 55s
(now it's a SYNCHRONIZE_CACHE command rather than a FORMAT_UNIT, but
symptoms are the same). Transcripts below.

- finally, it always takes 55s (+/- 1s since my syslog only shows time in
whole seconds) no matter what the drive (Panasonic or Toshiba) or the disk
or the scsi command...

Would anybody have any idea of where to look?  Could it be some weird
low-level timeout related to the hotplug capabilities of firewire?  for
example, the firewire chip could make some inquiries to the drive once in
a while to test whether it's still connected, but the drive does not reply
if it's busy with a long-timeout command?=20

thanks in advance for any clue!

  -- laurent

######################################################################
DEFAULT BEHAVIOR: GET A RESET AFTER 55 SECONDS:
######################################################################

#### FORMAT_UNIT START on a DVD-RAM: should not return before 1 hour or so.
#### scsi-generic command timeout set to 2 hours
#### This code works fine on true-SCSI DVD-RAM drives (blocks for about one=
 hour then returns success)

Jan  4 02:18:59 dvdjk kernel: ieee1394: sbp2: sbp2scsi_queuecommand
Jan  4 02:18:59 dvdjk kernel: ieee1394: sbp2: sbp2_send_command
Jan  4 02:18:59 dvdjk kernel: [scsi command]
Jan  4 02:18:59 dvdjk kernel:    Format Unit 00 00 00 00 00
Jan  4 02:18:59 dvdjk kernel: ieee1394: sbp2: SCSI transfer size =3D 0
Jan  4 02:18:59 dvdjk kernel: ieee1394: sbp2: SCSI s/g elements =3D 0
Jan  4 02:18:59 dvdjk kernel: ieee1394: sbp2: No data transfer
Jan  4 02:18:59 dvdjk kernel: ieee1394: sbp2: sbp2_check_sbp2_command
Jan  4 02:18:59 dvdjk kernel: [sbp2 command orb, 0x1e69b080]
Jan  4 02:18:59 dvdjk kernel:    80 00 00 00   00 00 00 00   00 00 00 00   =
00 00 00 00
Jan  4 02:18:59 dvdjk kernel:    8a 90 00 00   04 00 00 00   00 00 00 00   =
00 00 00 00
Jan  4 02:18:59 dvdjk kernel: ieee1394: sbp2(sbp2_link_orb_command): sendin=
g command orb de69b080, total orbs =3D 1
Jan  4 02:18:59 dvdjk kernel: ieee1394: sbp2(sbp2_link_orb_command): write =
command agent, command orb de69b080
Jan  4 02:18:59 dvdjk kernel: ieee1394: send packet 400: ffc09d10 ffc1ffff =
f0010008 00080000
Jan  4 02:18:59 dvdjk kernel: ohci1394_0: Inserting packet for node 65472, =
tlabel=3D39, tcode=3D0x1, speed=3D2
Jan  4 02:18:59 dvdjk kernel: ohci1394_0: Waking transmit DMA ctx=3D0
Jan  4 02:18:59 dvdjk kernel: ieee1394: sbp2(sbp2_link_orb_command): write =
command agent complete
Jan  4 02:18:59 dvdjk kernel: ohci1394_0: IntEvent: 00000001
Jan  4 02:18:59 dvdjk kernel: ohci1394_0: Got reqTxComplete interrupt statu=
s=3D0x00008012
Jan  4 02:18:59 dvdjk kernel: ohci1394_0: Packet sent to node 0 tcode=3D0x1=
 tLabel=3D0x27 ack=3D0x12 spd=3D0 dataLength=3D8 ctx=3D0
Jan  4 02:18:59 dvdjk kernel: ohci1394_0: IntEvent: 00000020
Jan  4 02:18:59 dvdjk kernel: ohci1394_0: Got RSPkt interrupt status=3D0x00=
008451
Jan  4 02:18:59 dvdjk kernel: ohci1394_0: Single packet rcv'd
Jan  4 02:18:59 dvdjk kernel: ohci1394_0: Packet received from node 0 ack=
=3D0x11 spd=3D2 tcode=3D0x2 length=3D16 ctx=3D0 tlabel=3D3
Jan  4 02:18:59 dvdjk kernel: ieee1394: received packet: ffc19d20 ffc00000 =
00000000

#### 55s later, problem:

Jan  4 02:19:54 dvdjk kernel: ohci1394_0: IntEvent: 00000010
Jan  4 02:19:54 dvdjk kernel: ohci1394_0: Got RQPkt interrupt status=3D0x00=
008451
Jan  4 02:19:54 dvdjk kernel: ohci1394_0: Single packet rcv'd
Jan  4 02:19:54 dvdjk kernel: ohci1394_0: Packet received from node 0 ack=
=3D0x11 spd=3D2 tcode=3D0x1 length=3D36 ctx=3D0 tlabel=3D0
Jan  4 02:19:54 dvdjk kernel: ieee1394: received packet: ffc10110 ffc0fffe =
00000000 00100000
Jan  4 02:19:54 dvdjk kernel: ieee1394: sbp2: sbp2_handle_status_write
Jan  4 02:19:54 dvdjk kernel: [sbp2 status write by device]
Jan  4 02:19:54 dvdjk kernel:    0b 0c 00 00   1e 69 b0 80   02 06 29 00   =
00 00 00 00
Jan  4 02:19:54 dvdjk kernel: ieee1394: sbp2: Found status for command ORB
Jan  4 02:19:54 dvdjk kernel: ieee1394: sbp2(sbp2_handle_status_write): mat=
ched command orb de69b080
Jan  4 02:19:54 dvdjk kernel: ieee1394: sbp2: CHECK CONDITION
Jan  4 02:19:54 dvdjk kernel: ieee1394: sbp2: sbp2_status_to_sense_data
Jan  4 02:19:54 dvdjk kernel: ieee1394: sbp2: Dead bit set - initiating fet=
ch agent reset
Jan  4 02:19:54 dvdjk kernel: ieee1394: sbp2: sbp2_agent_reset
Jan  4 02:19:54 dvdjk kernel: ieee1394: send packet 400: ffc0a100 ffc1ffff =
f0010004 0f000000
Jan  4 02:19:54 dvdjk kernel: ohci1394_0: Inserting packet for node 65472, =
tlabel=3D40, tcode=3D0x0, speed=3D2
Jan  4 02:19:54 dvdjk kernel: ohci1394_0: Waking transmit DMA ctx=3D0
Jan  4 02:19:54 dvdjk kernel: ieee1394: sbp2(sbp2_handle_status_write): com=
pleting command orb de69b080
Jan  4 02:19:54 dvdjk kernel: ieee1394: sbp2: Completing SCSI command
Jan  4 02:19:54 dvdjk kernel: ieee1394: sbp2: sbp2scsi_complete_command
Jan  4 02:19:54 dvdjk kernel: ieee1394: sbp2: SBP2_SCSI_STATUS_CHECK_CONDIT=
ION
Jan  4 02:19:54 dvdjk kernel: Format Unit 00 00 00 00 00
Jan  4 02:19:54 dvdjk kernel: Current bh15:00: sense key Unit Attention
Jan  4 02:19:54 dvdjk kernel: Additional sense indicates Power on,reset,or =
bus device reset occurred
Jan  4 02:19:54 dvdjk kernel: ohci1394_0: IntEvent: 00000001
Jan  4 02:19:54 dvdjk kernel: ohci1394_0: Got reqTxComplete interrupt statu=
s=3D0x00008012
Jan  4 02:19:54 dvdjk kernel: ohci1394_0: Packet sent to node 0 tcode=3D0x0=
 tLabel=3D0x28 ack=3D0x12 spd=3D0 data=3D0x0F000000 ctx=3D0
Jan  4 02:19:54 dvdjk kernel: ieee1394: sbp2(sbp2_handle_status_write): com=
mand orb completed
Jan  4 02:19:54 dvdjk kernel: ohci1394_0: IntEvent: 00000020
Jan  4 02:19:54 dvdjk kernel: ohci1394_0: Got RSPkt interrupt status=3D0x00=
008451
Jan  4 02:19:54 dvdjk kernel: ohci1394_0: Single packet rcv'd
Jan  4 02:19:54 dvdjk kernel: ohci1394_0: Packet received from node 0 ack=
=3D0x11 spd=3D2 tcode=3D0x2 length=3D16 ctx=3D0 tlabel=3D0
Jan  4 02:19:54 dvdjk kernel: ieee1394: received packet: ffc1a120 ffc00000 =
00000000

###########################################################################=
###
FORMAT_UNIT WITH IMMEDIATE RETURN: works fine...
###########################################################################=
###

#### FORMAT_UNIT START (and returns immediately):

Jan  4 20:53:44 dvdjk kernel: ieee1394: sbp2: sbp2scsi_queuecommand
Jan  4 20:53:44 dvdjk kernel: ieee1394: sbp2: sbp2_send_command
Jan  4 20:53:44 dvdjk kernel: [scsi command]
Jan  4 20:53:44 dvdjk kernel:    Format Unit 11 00 00 00 00
Jan  4 20:53:44 dvdjk kernel: ieee1394: sbp2: SCSI transfer size =3D c
Jan  4 20:53:44 dvdjk kernel: ieee1394: sbp2: SCSI s/g elements =3D 0
Jan  4 20:53:44 dvdjk kernel: ieee1394: sbp2: No scatter/gather
Jan  4 20:53:44 dvdjk kernel: ieee1394: sbp2(sbp2_create_command_orb)alloc(=
781): single bulk
Jan  4 20:53:44 dvdjk kernel: ieee1394: sbp2: sbp2_check_sbp2_command
Jan  4 20:53:44 dvdjk kernel: [sbp2 command orb, 0x119bf080]
Jan  4 20:53:44 dvdjk kernel:    80 00 00 00   00 00 00 00   ff c1 00 00   =
11 4e 80 00
Jan  4 20:53:44 dvdjk kernel:    82 90 00 0c   04 11 00 00   00 00 00 00   =
00 00 00 00
Jan  4 20:53:44 dvdjk kernel: ieee1394: sbp2(sbp2_link_orb_command): sendin=
g command orb d19bf080, total orbs =3D 1
Jan  4 20:53:44 dvdjk kernel: ieee1394: sbp2(sbp2_link_orb_command): write =
command agent, command orb d19bf080
Jan  4 20:53:44 dvdjk kernel: ieee1394: send packet 400: ffc0dd10 ffc1ffff =
f0010008 00080000
Jan  4 20:53:44 dvdjk kernel: ohci1394_0: Inserting packet for node 65472, =
tlabel=3D55, tcode=3D0x1, speed=3D2
Jan  4 20:53:44 dvdjk kernel: ohci1394_0: Waking transmit DMA ctx=3D0
Jan  4 20:53:44 dvdjk kernel: ieee1394: sbp2(sbp2_link_orb_command): write =
command agent complete
Jan  4 20:53:44 dvdjk kernel: ohci1394_0: IntEvent: 00000001
Jan  4 20:53:44 dvdjk kernel: ohci1394_0: Got reqTxComplete interrupt statu=
s=3D0x00008012
Jan  4 20:53:44 dvdjk kernel: ohci1394_0: Packet sent to node 0 tcode=3D0x1=
 tLabel=3D0x37 ack=3D0x12 spd=3D0 dataLength=3D8 ctx=3D0
Jan  4 20:53:44 dvdjk kernel: ohci1394_0: IntEvent: 00000020
Jan  4 20:53:44 dvdjk kernel: ohci1394_0: Got RSPkt interrupt status=3D0x00=
008451
Jan  4 20:53:44 dvdjk kernel: ohci1394_0: Single packet rcv'd
Jan  4 20:53:44 dvdjk kernel: ohci1394_0: Packet received from node 0 ack=
=3D0x11 spd=3D2 tcode=3D0x2 length=3D16 ctx=3D0 tlabel=3D28
Jan  4 20:53:44 dvdjk kernel: ieee1394: received packet: ffc1dd20 ffc00000 =
00000000
Jan  4 20:53:44 dvdjk kernel: ohci1394_0: IntEvent: 00000010
Jan  4 20:53:44 dvdjk kernel: ohci1394_0: Got RQPkt interrupt status=3D0x00=
008451
Jan  4 20:53:44 dvdjk kernel: ohci1394_0: Single packet rcv'd
Jan  4 20:53:44 dvdjk kernel: ohci1394_0: Packet received from node 0 ack=
=3D0x11 spd=3D2 tcode=3D0x1 length=3D28 ctx=3D0 tlabel=3D28
Jan  4 20:53:44 dvdjk kernel: ieee1394: received packet: ffc10510 ffc0fffe =
00000000 00080000
Jan  4 20:53:44 dvdjk kernel: ieee1394: sbp2: sbp2_handle_status_write
Jan  4 20:53:44 dvdjk kernel: [sbp2 status write by device]
Jan  4 20:53:44 dvdjk kernel:    41 00 00 00   11 9b f0 80
Jan  4 20:53:44 dvdjk kernel: ieee1394: sbp2: Found status for command ORB
Jan  4 20:53:44 dvdjk kernel: ieee1394: sbp2(sbp2_handle_status_write): mat=
ched command orb d19bf080
Jan  4 20:53:44 dvdjk kernel: ieee1394: sbp2(sbp2util_free_command_dma)free=
(780): single bulk
Jan  4 20:53:44 dvdjk kernel: ieee1394: sbp2(sbp2_handle_status_write): com=
pleting command orb d19bf080
Jan  4 20:53:44 dvdjk kernel: ieee1394: sbp2: Completing SCSI command
Jan  4 20:53:44 dvdjk kernel: ieee1394: sbp2: sbp2scsi_complete_command
Jan  4 20:53:44 dvdjk kernel: ieee1394: sbp2: sbp2_check_sbp2_response
Jan  4 20:53:44 dvdjk kernel: ieee1394: sbp2(sbp2_handle_status_write): com=
mand orb completed

#### Do a TEST_UNIT_READY every 5 minutes until unit becomes ready:

Jan  4 20:58:44 dvdjk kernel: ieee1394: sbp2: sbp2scsi_queuecommand
Jan  4 20:58:44 dvdjk kernel: ieee1394: sbp2: sbp2_send_command
Jan  4 20:58:44 dvdjk kernel: [scsi command]
Jan  4 20:58:44 dvdjk kernel:    Test Unit Ready 00 00 00 00 00
Jan  4 20:58:44 dvdjk kernel: ieee1394: sbp2: SCSI transfer size =3D 0
Jan  4 20:58:44 dvdjk kernel: ieee1394: sbp2: SCSI s/g elements =3D 0
Jan  4 20:58:44 dvdjk kernel: ieee1394: sbp2: No data transfer
Jan  4 20:58:44 dvdjk kernel: ieee1394: sbp2: sbp2_check_sbp2_command
Jan  4 20:58:44 dvdjk kernel: [sbp2 command orb, 0x10abc080]
Jan  4 20:58:44 dvdjk kernel:    80 00 00 00   00 00 00 00   00 00 00 00   =
00 00 00 00
Jan  4 20:58:44 dvdjk kernel:    8a 90 00 00   00 00 00 00   00 00 00 00   =
00 00 00 00
Jan  4 20:58:44 dvdjk kernel: ieee1394: sbp2(sbp2_link_orb_command): sendin=
g command orb d0abc080, total orbs =3D 1
Jan  4 20:58:44 dvdjk kernel: ieee1394: sbp2(sbp2_link_orb_command): write =
command agent, command orb d0abc080
Jan  4 20:58:44 dvdjk kernel: ieee1394: send packet 400: ffc0e110 ffc1ffff =
f0010008 00080000
Jan  4 20:58:44 dvdjk kernel: ohci1394_0: Inserting packet for node 65472, =
tlabel=3D56, tcode=3D0x1, speed=3D2
Jan  4 20:58:44 dvdjk kernel: ohci1394_0: Waking transmit DMA ctx=3D0
Jan  4 20:58:44 dvdjk kernel: ieee1394: sbp2(sbp2_link_orb_command): write =
command agent complete
Jan  4 20:58:44 dvdjk kernel: ohci1394_0: IntEvent: 00000001
Jan  4 20:58:44 dvdjk kernel: ohci1394_0: Got reqTxComplete interrupt statu=
s=3D0x00008012
Jan  4 20:58:44 dvdjk kernel: ohci1394_0: Packet sent to node 0 tcode=3D0x1=
 tLabel=3D0x38 ack=3D0x12 spd=3D0 dataLength=3D8 ctx=3D0
Jan  4 20:58:44 dvdjk kernel: ohci1394_0: IntEvent: 00000020
Jan  4 20:58:44 dvdjk kernel: ohci1394_0: Got RSPkt interrupt status=3D0x00=
008451
Jan  4 20:58:44 dvdjk kernel: ohci1394_0: Single packet rcv'd
Jan  4 20:58:44 dvdjk kernel: ohci1394_0: Packet received from node 0 ack=
=3D0x11 spd=3D2 tcode=3D0x2 length=3D16 ctx=3D0 tlabel=3D61
Jan  4 20:58:44 dvdjk kernel: ieee1394: received packet: ffc1e120 ffc00000 =
00000000
Jan  4 20:58:44 dvdjk kernel: ohci1394_0: IntEvent: 00000010
Jan  4 20:58:44 dvdjk kernel: ohci1394_0: Got RQPkt interrupt status=3D0x00=
008451
Jan  4 20:58:44 dvdjk kernel: ohci1394_0: Single packet rcv'd
Jan  4 20:58:44 dvdjk kernel: ohci1394_0: Packet received from node 0 ack=
=3D0x11 spd=3D2 tcode=3D0x1 length=3D36 ctx=3D0 tlabel=3D61
Jan  4 20:58:44 dvdjk kernel: ieee1394: received packet: ffc10110 ffc0fffe =
00000000 00100000
Jan  4 20:58:44 dvdjk kernel: ieee1394: sbp2: sbp2_handle_status_write
Jan  4 20:58:44 dvdjk kernel: [sbp2 status write by device]
Jan  4 20:58:44 dvdjk kernel:    0b 0c 00 00   10 ab c0 80   02 02 04 04   =
00 00 00 00
Jan  4 20:58:44 dvdjk kernel: ieee1394: sbp2: Found status for command ORB
Jan  4 20:58:44 dvdjk kernel: ieee1394: sbp2(sbp2_handle_status_write): mat=
ched command orb d0abc080
Jan  4 20:58:44 dvdjk kernel: ieee1394: sbp2: CHECK CONDITION
Jan  4 20:58:44 dvdjk kernel: ieee1394: sbp2: sbp2_status_to_sense_data
Jan  4 20:58:44 dvdjk kernel: ieee1394: sbp2: Dead bit set - initiating fet=
ch agent reset
Jan  4 20:58:44 dvdjk kernel: ieee1394: sbp2: sbp2_agent_reset
Jan  4 20:58:44 dvdjk kernel: ieee1394: send packet 400: ffc0e500 ffc1ffff =
f0010004 0f000000
Jan  4 20:58:44 dvdjk kernel: ohci1394_0: Inserting packet for node 65472, =
tlabel=3D57, tcode=3D0x0, speed=3D2
Jan  4 20:58:44 dvdjk kernel: ohci1394_0: Waking transmit DMA ctx=3D0
Jan  4 20:58:44 dvdjk kernel: ieee1394: sbp2(sbp2_handle_status_write): com=
pleting command orb d0abc080
Jan  4 20:58:44 dvdjk kernel: ieee1394: sbp2: Completing SCSI command
Jan  4 20:58:44 dvdjk kernel: ieee1394: sbp2: sbp2scsi_complete_command
Jan  4 20:58:44 dvdjk kernel: ieee1394: sbp2: SBP2_SCSI_STATUS_CHECK_CONDIT=
ION
Jan  4 20:58:44 dvdjk kernel: Test Unit Ready 00 00 00 00 00
Jan  4 20:58:44 dvdjk kernel: Current bh15:00: sense key Not Ready

#### ok, formatting is in progress:

Jan  4 20:58:44 dvdjk kernel: Additional sense indicates Logical unit not r=
eady,format in progress

Jan  4 20:58:44 dvdjk kernel: ohci1394_0: IntEvent: 00000001
Jan  4 20:58:44 dvdjk kernel: ohci1394_0: Got reqTxComplete interrupt statu=
s=3D0x00008012
Jan  4 20:58:44 dvdjk kernel: ohci1394_0: Packet sent to node 0 tcode=3D0x0=
 tLabel=3D0x39 ack=3D0x12 spd=3D0 data=3D0x0F000000 ctx=3D0
Jan  4 20:58:44 dvdjk kernel: ieee1394: sbp2(sbp2_handle_status_write): com=
mand orb completed
Jan  4 20:58:44 dvdjk kernel: ohci1394_0: IntEvent: 00000020
Jan  4 20:58:44 dvdjk kernel: ohci1394_0: Got RSPkt interrupt status=3D0x00=
008451
Jan  4 20:58:44 dvdjk kernel: ohci1394_0: Single packet rcv'd
Jan  4 20:58:44 dvdjk kernel: ohci1394_0: Packet received from node 0 ack=
=3D0x11 spd=3D2 tcode=3D0x2 length=3D16 ctx=3D0 tlabel=3D61
Jan  4 20:58:44 dvdjk kernel: ieee1394: received packet: ffc1e520 ffc00000 =
00000000

#### this will repeat for an hour or so, at which time the unit becomes rea=
dy and the format is complete.
#### mke2fs and mount will succeed on that disk and everything is good.

###########################################################################=
###
NOW RECORDING A DVD-R: ERROR AFTER 55s DURING FIXATION
###########################################################################=
###

#### START home-patched version of dvdrecord that supports the Panasonic
#### LF-D310/LF-D311 DVD-RAM/DVD-R combo drive:

[root@dvdjk u]# dvdrecord -v -dao dev=3D0,0,0 driver=3Dmmc_mdvd dvd.iso
dvdrtools v0.1.3
Portions (c) 2002-2003 Ark Linux <bero@arklinux.org>
Based on:
Cdrecord 1.11a15 (i686-pc-linux-gnu) Copyright (C) 1995-2001 J?rg Schilling
TOC Type: 1 =3D CD-ROM
scsidev: '0,0,0'
scsibus: 0 target: 0 lun: 0
Linux sg driver version: 3.1.24
Using libscg version 'schily-0.5'
atapi: 1
Device type    : Removable CD-ROM
Version        : 2
Response Format: 2
Capabilities   :
Vendor_info    : 'MATSHITA'
Identifikation : 'DVD-RAM LF-D310 '
Revision       : 'A122'
Device seems to be: Generic mmc2 DVD.
### forcing driver...
dvdrecord: WARNING: Trying to use other driver on known device.
### ok so far 1...
### ok so far 2...
### ok so far 3...
### adding SAO flag...
### ok 1
Using generic SCSI-3/mmc DVD-R(W) driver (mmc_mdvd).
Driver flags   : SWABAUDIO
Supported modes: SAO
Drive buf size : 720896 =3D 704 KB
FIFO size      : 4194304 =3D 4096 KB
Track 01: data  4111 MB
Total size:     4722 MB (467:49.33) =3D 2105200 sectors
Lout start:     4722 MB (467:51/25) =3D 2105200 sectors
Current Secsize: 2048
### ok so far...
  ATIP start of lead in:  -150 (00:00/00)
Disk type:    unknown
Manuf. index: -1
Manufacturer: unknown (not in table)
Blocks total: 2298496 Blocks current: 2298496 Blocks remaining: 193296
Starting to write CD/DVD at speed 1 in write mode for single session.
Last chance to quit, starting real write in 0 seconds. Operation starts.
Waiting for reader process to fill input buffer ... input buffer ready.
trackno=3D0
Performing OPC...
Sending CUE sheet...
dvdrecord: WARNING: Drive returns wrong startsec (0) using -150
Starting new track at sector: 0
Track 01: 4111 of 4111 MB written (fifo 100%).
Track 01: Total bytes read/written: 4311449600/4311449600 (2105200 sectors).
Writing  time: 3133.564s
Fixating...
dvdrecord: Input/output error. flush cache: scsi sendcmd: no error
CDB:  35 00 00 00 00 00 00 00 00 00
status: 0x2 (CHECK CONDITION)
Sense Bytes: 70 00 06 00 00 00 00 0A 00 00 00 00 29 00 00 00
Sense Key: 0x6 Unit Attention, Segment 0
Sense Code: 0x29 Qual 0x00 (power on, reset, or bus device reset occurred) =
Fru 0x0
Sense flags: Blk 0 (not valid)

#### Same error, same time to get it...

cmd finished after 55.401s timeout 1000s

Trouble flushing the cache
Fixating time:  215.302s
dvdrecord: fifo had 67910 puts and 67910 gets.
dvdrecord: fifo was 0 times empty and 67795 times full, min fill was 90%.
[root@dvdjk u]#

#### Looking at the dvdrecord code, the error occurred during a
#### SYNCHRONIZE_CACHE scsi command with a timeout > 56s






