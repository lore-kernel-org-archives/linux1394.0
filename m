Subject: SanDisk Ultra ImageMate reader
From: Bernard Leach <leachbj@bouncycastle.org>
Message-Id: <1053454993.4199.20.camel@localhost>
Mime-Version: 1.0
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Tue May 20 11:24:13 2003
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: linux1394-devel@lists.sourceforge.net

Hi all,

[ I have previously posted to the user list without luck.  I thought I
might be more successful here!

One short update, I have updated to the SVN version and am still having
the same problems (although this version does not seem to crash my
machine every second modprobe!).  I have managed once to somehow get the
disk recognised (without first using XP) - I had modified the sbp2
module to send a dummy orb after the login and agent reset, but this
result is not reliably reproducable.
 ]

I am trying to get the SanDisk Ultra ImageMate firewire reader working
under linux and sofar have had some strange problems.

I am using a stock 2.4.20 kernel and have previously used the sbp2
module with my iPod so I know it basically works :)

When I start up the sbp2 module the drive is seen but the process fails
with SCSI errors:

May 14 16:09:18 xenon sda : READ CAPACITY failed.
May 14 16:09:18 xenon sda : status = 1, message = 00, host = 0, driver =
08
May 14 16:09:18 xenon Info fld=0x26e000 (nonstd), Current sd00:00: sense
key Not Ready
May 14 16:09:18 xenon sda : block size assumed to be 512 bytes, disk
size 1GB.
May 14 16:09:18 xenon /dev/scsi/host1/bus0/target0/lun0: I/O error: dev
08:00, sector 0
May 14 16:09:18 xenon I/O error: dev 08:00, sector 0
May 14 16:09:18 xenon unable to read partition table

The driver works fine under Windows XP and the strange part is that when
I try the drive under Linux after using it with Windows it works fine
(as long as I keep it powered in between).

I have more detailed logs;

- Everything seems to be going well in both cases until they both see
this error;

May 14 16:09:18 xenon [scsi command]
May 14 16:09:18 xenon Test Unit Ready 00 00 00 00 00
May 14 16:09:18 xenon [sbp2 status write by device]
May 14 16:09:18 xenon 4b 0c 00 00 16 ba 90 80 02 06 29 00 00 00 00 00
May 14 16:09:18 xenon ieee1394: sbp2: Found status for command ORB
May 14 16:09:18 xenon ieee1394: sbp2(sbp2_handle_status_write): matched
command orb d6ba9080
May 14 16:09:18 xenon ieee1394: sbp2: CHECK CONDITION
May 14 16:09:18 xenon ieee1394: sbp2: sbp2_status_to_sense_data
May 14 16:09:18 xenon ieee1394: sbp2: Dead bit set - initiating fetch
agent reset


- Then the Test Unit Ready seems to be retried. This is where the
differences start. First is the log from the failed startup.

May 14 16:09:18 xenon [scsi command]
May 14 16:09:18 xenon Test Unit Ready 00 00 00 00 00
[...]
May 14 16:09:18 xenon [sbp2 status write by device]
May 14 16:09:18 xenon 43 0c 00 00 13 54 40 80 02 02 3a 00 00 00 00 00
May 14 16:09:18 xenon ieee1394: sbp2: Found status for command ORB
May 14 16:09:18 xenon ieee1394: sbp2(sbp2_handle_status_write): matched
command orb d3544080
May 14 16:09:18 xenon ieee1394: sbp2: CHECK CONDITION
May 14 16:09:18 xenon ieee1394: sbp2: sbp2_status_to_sense_data
May 14 16:09:18 xenon ieee1394: sbp2(sbp2_handle_status_write):
completing command orb d3544080
May 14 16:09:18 xenon ieee1394: sbp2: Completing SCSI command
May 14 16:09:18 xenon ieee1394: sbp2: sbp2scsi_complete_command
May 14 16:09:18 xenon ieee1394: sbp2: SBP2_SCSI_STATUS_CHECK_CONDITION
May 14 16:09:18 xenon Test Unit Ready 00 00 00 00 00
May 14 16:09:18 xenon Current bh00:00: sense key Not Ready
May 14 16:09:18 xenon Additional sense indicates Medium not present
May 14 16:09:18 xenon [scsi command]
May 14 16:09:18 xenon Read Capacity 00 00 00 00 00 00 00 00 00
May 14 16:09:18 xenon [sbp2 status write by device]
May 14 16:09:18 xenon 4b 0c 00 00 16 ba 90 80 02 02 00 00 00 26 e0 00
May 14 16:09:18 xenon ieee1394: sbp2: Found status for command ORB
May 14 16:09:18 xenon ieee1394: sbp2(sbp2_handle_status_write): matched
command orb d6ba9080
May 14 16:09:18 xenon ieee1394: sbp2: CHECK CONDITION
May 14 16:09:18 xenon ieee1394: sbp2: sbp2_status_to_sense_data
May 14 16:09:18 xenon ieee1394: sbp2: Dead bit set - initiating fetch
agent reset
May 14 16:09:18 xenon ieee1394: sbp2: sbp2_agent_reset

The failed startup then reties the Read Capacity a couple of times and
it fails in the same way.

- The one that works

May 14 16:52:14 xenon [scsi command]
May 14 16:52:14 xenon Test Unit Ready 00 00 00 00 00
May 14 16:52:14 xenon [sbp2 status write by device]
May 14 16:52:14 xenon 41 00 00 00 1e 86 20 80
May 14 16:52:14 xenon ieee1394: sbp2: Found status for command ORB
May 14 16:52:14 xenon ieee1394: sbp2(sbp2_handle_status_write): matched
command orb de862080
May 14 16:52:14 xenon ieee1394: sbp2(sbp2_handle_status_write):
completing command orb de862080
May 14 16:52:14 xenon [scsi command]
May 14 16:52:14 xenon Read Capacity 00 00 00 00 00 00 00 00 00
May 14 16:52:14 xenon [sbp2 status write by device]
May 14 16:52:14 xenon 41 00 00 00 1d d5 d0 80
May 14 16:52:14 xenon ieee1394: sbp2: Found status for command ORB
May 14 16:52:14 xenon ieee1394: sbp2(sbp2_handle_status_write): matched
command orb ddd5d080
May 14 16:52:14 xenon ieee1394: sbp2(sbp2_handle_status_write):
completing command orb ddd5d080
May 14 16:52:14 xenon SCSI device sda: 15680 512-byte hdwr sectors (8
MB)

Any ideas how I could solve this problem or further debug that might
help?

cheers,
bern.





