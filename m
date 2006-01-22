Message-ID: <43D3EF45.5080002@xs4all.nl>
From: Mark Brand <brandm@xs4all.nl>
MIME-Version: 1.0
Subject: Re: [PATCH] sbp2: variable status FIFO address (fix login timeout)
References: <tkrat.0b12744529e9c90b@s5r6.in-berlin.de> <43D396FF.1030305@xs4all.nl> <43D3AA72.1020600@s5r6.in-berlin.de>
In-Reply-To: <43D3AA72.1020600@s5r6.in-berlin.de>
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Sun Jan 22 12:48:03 2006
Content-Type: text/plain; charset=ISO-8859-1
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: linux1394-devel@lists.sourceforge.net

Stefan Richter wrote:
> Mark Brand wrote:
>> I reversed the older ALI-specific workaround patch and applied your new
>> patch. The ALI controller works and the TI controller still works. The
>> syslog output from plugging in the Argosy HD enclosure follows.
>
> Thanks for taking the time and trying it out.
>
>> There are lines about "sda:asking for cache data failed" and "sda: got
>> wrong page", but I suppose these are innocuous.
>
> I think so too. There are obviously some non-critical differences
> between how some SBP-2 bridges and sd_mod expect SCSI command set
> implementations to look like. I.e. it is about higher levels than IEEE
> 1394/ SBP-2 transport protocol.
Some good news and some bad news.

First the good news: I seem to get a connection very reliably now when I
plug in. Previously, with the ALI-specific patch or using the T1
controller most attempts ended with "Error parsing configrom". Is this
possible?

Now the bad news: I'm seeing something that's not very nice after a
period of intense writing to the drive. When I go back to the
ALI-specific patch, this problem doesn't seem to be there. Even more
worrying is that this is happening on the TI controller. (I have not
used the ALI controller as intensively yet.) Here is syslog:

Jan 22 21:11:44 haydn kernel: ieee1394: sbp2: aborting sbp2 command
Jan 22 21:11:44 haydn kernel: sd 0:0:0:0:
Jan 22 21:11:44 haydn kernel:         command: Write (10): 2a 00 00 04
00 ef 00 00 08 00
Jan 22 21:11:54 haydn kernel: ieee1394: sbp2: aborting sbp2 command
Jan 22 21:11:54 haydn kernel: sd 0:0:0:0:
Jan 22 21:11:54 haydn kernel:         command: Test Unit Ready: 00 00 00
00 00 00
Jan 22 21:11:54 haydn kernel: ieee1394: sbp2: aborting sbp2 command
Jan 22 21:11:54 haydn kernel: sd 0:0:0:0:
Jan 22 21:11:54 haydn kernel:         command: Write (10): 2a 00 01 d4
00 3f 00 00 28 00
Jan 22 21:12:04 haydn kernel: ieee1394: sbp2: aborting sbp2 command
Jan 22 21:12:04 haydn kernel: sd 0:0:0:0:
Jan 22 21:12:04 haydn kernel:         command: Test Unit Ready: 00 00 00
00 00 00
Jan 22 21:12:04 haydn kernel: ieee1394: sbp2: aborting sbp2 command
Jan 22 21:12:04 haydn kernel: sd 0:0:0:0:
Jan 22 21:12:04 haydn kernel:         command: Write (10): 2a 00 08 a8
00 3f 00 00 08 00
Jan 22 21:12:14 haydn kernel: ieee1394: sbp2: aborting sbp2 command
Jan 22 21:12:14 haydn kernel: sd 0:0:0:0:
Jan 22 21:12:14 haydn kernel:         command: Test Unit Ready: 00 00 00
00 00 00
Jan 22 21:12:14 haydn kernel: ieee1394: sbp2: aborting sbp2 command
Jan 22 21:12:14 haydn kernel: sd 0:0:0:0:
Jan 22 21:12:14 haydn kernel:         command: Write (10): 2a 00 08 a8
00 47 00 00 20 00
Jan 22 21:12:24 haydn kernel: ieee1394: sbp2: aborting sbp2 command
Jan 22 21:12:24 haydn kernel: sd 0:0:0:0:
Jan 22 21:12:24 haydn kernel:         command: Test Unit Ready: 00 00 00
00 00 00
Jan 22 21:12:24 haydn kernel: ieee1394: sbp2: aborting sbp2 command
Jan 22 21:12:24 haydn kernel: sd 0:0:0:0:
Jan 22 21:12:24 haydn kernel:         command: Write (10): 2a 00 0c 0c
00 3f 00 00 08 00
Jan 22 21:12:34 haydn kernel: ieee1394: sbp2: aborting sbp2 command
[snip]
Jan 22 21:13:04 haydn kernel: ieee1394: sbp2: aborting sbp2 command
Jan 22 21:13:04 haydn kernel: sd 0:0:0:0:
Jan 22 21:13:04 haydn kernel:         command: Test Unit Ready: 00 00 00
00 00 00
Jan 22 21:13:04 haydn kernel: ieee1394: sbp2: reset requested
Jan 22 21:13:04 haydn kernel: ieee1394: sbp2: Generating sbp2 fetch
agent reset
Jan 22 21:13:04 haydn modprobe: FATAL: Error inserting sonypi
(/lib/modules/2.6.15-rc6-git2-2-default/kernel/drivers/c
har/sonypi.ko): No such device
Jan 22 21:13:14 haydn kernel: ieee1394: sbp2: aborting sbp2 command
Jan 22 21:13:14 haydn kernel: sd 0:0:0:0:
Jan 22 21:13:14 haydn kernel:         command: Test Unit Ready: 00 00 00
00 00 00
Jan 22 21:13:14 haydn kernel: ieee1394: sbp2: reset requested
Jan 22 21:13:14 haydn kernel: ieee1394: sbp2: Generating sbp2 fetch
agent reset
Jan 22 21:13:19 haydn kernel: ieee1394: Node changed: 0-01:1023 -> 0-00:1023
Jan 22 21:13:19 haydn kernel: ieee1394: Node suspended:
ID:BUS[0-00:1023]  GUID[0030e00e82006829]
Jan 22 21:13:24 haydn kernel: ieee1394: sbp2: reset requested
Jan 22 21:13:24 haydn kernel: usb 3-1: USB disconnect, address 3
Jan 22 21:13:34 haydn kernel: sd 0:0:0:0: scsi: Device offlined - not
ready after error recovery
Jan 22 21:13:34 haydn last message repeated 7 times
Jan 22 21:13:34 haydn kernel: sd 0:0:0:0: SCSI error: return code = 0x10000
Jan 22 21:13:34 haydn kernel: end_request: I/O error, dev sda, sector
217317447
Jan 22 21:13:34 haydn kernel: Buffer I/O error on device sda1, logical
block 27164673
Jan 22 21:13:34 haydn kernel: lost page write due to I/O error on sda1
Jan 22 21:13:34 haydn kernel: sd 0:0:0:0: rejecting I/O to device being
removed
Jan 22 21:13:34 haydn kernel: Buffer I/O error on device sda1, logical
block 38535168
Jan 22 21:13:34 haydn kernel: lost page write due to I/O error on sda1
Jan 22 21:13:34 haydn kernel: Buffer I/O error on device sda1, logical
block 38535169
Jan 22 21:13:34 haydn kernel: lost page write due to I/O error on sda1
Jan 22 21:13:34 haydn kernel: sd 0:0:0:0: rejecting I/O to device being
removed
Jan 22 21:13:34 haydn kernel: Buffer I/O error on device sda1, logical
block 44859393
Jan 22 21:13:34 haydn kernel: lost page write due to I/O error on sda1
Jan 22 21:13:34 haydn kernel: Buffer I/O error on device sda1, logical
block 44859394
Jan 22 21:13:34 haydn kernel: lost page write due to I/O error on sda1
Jan 22 21:13:34 haydn kernel: sd 0:0:0:0: rejecting I/O to device being
removed
Jan 22 21:13:34 haydn last message repeated 34 times
Jan 22 21:13:34 haydn kernel: Buffer I/O error on device sda1, logical
block 48136192
Jan 22 21:13:34 haydn kernel: lost page write due to I/O error on sda1
Jan 22 21:13:34 haydn kernel: Buffer I/O error on device sda1, logical
block 48136193
Jan 22 21:13:34 haydn kernel: lost page write due to I/O error on sda1
Jan 22 21:13:34 haydn kernel: Buffer I/O error on device sda1, logical
block 48136194
Jan 22 21:13:34 haydn kernel: lost page write due to I/O error on sda1
Jan 22 21:13:34 haydn kernel: sd 0:0:0:0: rejecting I/O to device being
removed
Jan 22 21:13:34 haydn last message repeated 112 times
Jan 22 21:13:34 haydn kernel: sd 0:0:0:0: SCSI error: return code = 0x10000
Jan 22 21:13:34 haydn kernel: end_request: I/O error, dev sda, sector
217317439





