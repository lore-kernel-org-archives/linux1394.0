Message-ID: <245001c29be4$dbb69520$1548a93f@shawn>
From: "Shawn Ramsey" <shawn@cpl.net>
References: <200212042136.gB4LacZo009118@hirsch.in-berlin.de>
Subject: sbp2 problems/IO errors
MIME-Version: 1.0
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Wed Dec  4 14:35:10 2002
Content-Type: text/plain;
	charset="iso-8859-1"
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: linux1394-devel@lists.sourceforge.net

We have been having random firewire problems. Symptoms include firewire
mounts just dissapearing (still shows in df, but an ls shows no data),
unable to write to drives but able to read for the most part, and errors
like below. The IO Errors happen on random drives, and the mounts
dissapearing happens in a random fashion.... We have 8 firewire drives, its
running a news server. Typically only one drive would be written to at once,
with random reads to all drives... Is there any hope of tracking this down?
Would be glad to grant access to server if anyone can help, or if I can do
anything that would help, please say so. :(



I/O error: dev 08:51, sector 4168
 I/O error: dev 08:51, sector 48697448
 I/O error: dev 08:51, sector 88170464
 I/O error: dev 08:51, sector 4168
 I/O error: dev 08:51, sector 48697448
 I/O error: dev 08:51, sector 88170464
 I/O error: dev 08:51, sector 4168
 I/O error: dev 08:51, sector 48697448
 I/O error: dev 08:51, sector 88170464

There was no device in /dev with a minor/major of  8/51 :


root@news dev]# ls -la |grep "8,  51"

brw-rw----    1 root     disk       8,  51 Aug 30  2001 sdd3

closest device this would corrspond to would be this mount :

/dev/sdd1             96149004  87184936   8964068  91% /mnt/fire1


ieee1394: sbp2: sbp2util_allocate_request_packet - no packets available!
ieee1394: sbp2: sbp2util_allocate_write_request_packet failed
ieee1394: sbp2: sbp2util_allocate_request_packet - no packets available!
ieee1394: sbp2: sbp2util_allocate_write_request_packet failed
ieee1394: sbp2: sbp2util_allocate_request_packet - no packets available!
ieee1394: sbp2: sbp2util_allocate_write_request_packet failed
ieee1394: sbp2: sbp2util_allocate_request_packet - no packets available!
ieee1394: sbp2: sbp2util_allocate_write_request_packet failed
ieee1394: sbp2: aborting sbp2 command
Write (10) 00 07 bf af 6f 00 00 f8 00
ieee1394: sbp2: aborting sbp2 command
Test Unit Ready 00 00 00 00 00
ieee1394: sbp2: aborting sbp2 command
Write (10) 00 07 83 30 4f 00 00 18 00

EXT3-fs error (device sd(8,81)): ext3_get_inode_loc: unable to read inode
block
- inode=240, block=16


The above errors all came when running 2.4.20 kernel, am back to 2.4.19 and
no longer getting any errors except the unsolicited packet error below. When
ir first came up, we got this once :


ieee1394: sbp2: aborting sbp2 command
Read (10) 00 09 75 28 b7 00 00 38 00
ieee1394: sbp2: aborting sbp2 command
Test Unit Ready 00 00 00 00 00
ieee1394: sbp2: reset requested
ieee1394: sbp2: Generating sbp2 fetch agent reset
ieee1394: sbp2: aborting sbp2 command
Test Unit Ready 00 00 00 00 00
ieee1394: sbp2: reset requested
ieee1394: sbp2: Generating sbp2 fetch agent reset




we also get lots of errors like this

ieee1394: contents: ffc0a120 ffc50000 00000000 8451a2fb
ieee1394: unsolicited response packet received - np






