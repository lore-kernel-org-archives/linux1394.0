From: "James Goodwin" <jamesg@filanet.com>
Subject: RE: sbp2 problems/IO errors
Message-ID: <OLEAJILPACPICKCLJJHCGEONDFAA.jamesg@filanet.com>
MIME-Version: 1.0
In-Reply-To: <E18K12b-0004xe-00@sc8-sf-list2.sourceforge.net>
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Thu Dec  5 16:07:06 2002
Content-Type: text/plain;
	charset="iso-8859-1"
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: linux1394-devel@lists.sourceforge.net
Cc: shawn@cpl.net

Hi Shawn,

> ieee1394: sbp2: sbp2util_allocate_request_packet - no packets available!
> ieee1394: sbp2: sbp2util_allocate_write_request_packet failed
> ieee1394: sbp2: sbp2util_allocate_request_packet - no packets available!
> ieee1394: sbp2: sbp2util_allocate_write_request_packet failed
> ieee1394: sbp2: sbp2util_allocate_request_packet - no packets available!
> ieee1394: sbp2: sbp2util_allocate_write_request_packet failed
> ieee1394: sbp2: sbp2util_allocate_request_packet - no packets available!
> ieee1394: sbp2: sbp2util_allocate_write_request_packet failed
> ieee1394: sbp2: aborting sbp2 command
> Write (10) 00 07 bf af 6f 00 00 f8 00
> ieee1394: sbp2: aborting sbp2 command
> Test Unit Ready 00 00 00 00 00
> ieee1394: sbp2: aborting sbp2 command
> Write (10) 00 07 83 30 4f 00 00 18 00

This is definitely a software bug. The allocation of request packets has
changed substantially for the 2.5 kernel (and it might be worth synch'ing
the sbp2 driver to the 2.4 branch - work for me).

I took a quick look at the differences between the 2.4.19 and 2.4.20
versions, and can see that the code for returning request packets to the
pool has been changed. Here are a couple of suggestions to help track down
the problem:

- In sbp2.h, change the #define SBP2_MAX_REQUEST_PACKETS from
(sbp2_max_outstanding_cmds * 2) to (sbp2_max_outstanding_cmds * 4). This
just bumps up the number of request packets in our pool. I'm worried that
the request packets are not being returned to the pool before the next I/O
request comes down, so increasing the number available might help.

- Try loading the sbp2 module with sbp2_serialize_io=1 (e.g. insmod sbp2
sbp2_serialize_io=1). This configures the sbp2 driver to serialize all I/O
to the drives, resulting in a little bit of a performance hit. But, will be
interesting to see how this works for you.

> EXT3-fs error (device sd(8,81)): ext3_get_inode_loc: unable to read inode
> block
> - inode=240, block=16

The aborted commands (due to the failed request packet allocation) are the
reason for your I/O errors.

> The above errors all came when running 2.4.20 kernel, am back to
> 2.4.19 and
> no longer getting any errors except the unsolicited packet error
> below. When
> ir first came up, we got this once :
> ...
> we also get lots of errors like this
>
> ieee1394: contents: ffc0a120 ffc50000 00000000 8451a2fb
> ieee1394: unsolicited response packet received - np

This is an outstanding issue in the core 1394 drivers which needs to be
fixed. It occurs when the 1394 response is handled before the original
request packet ACK by the ohci1394 driver... due to heavy I/O (and
interrupts) on the 1394 bus.

For now, it might help if you enable the sbp2_serialize_io module option
here as well.

Hope this helps,
--James





