Message-Id: <200212060023.gB60NTYW016003@hirsch.in-berlin.de>
From: Stefan Richter <stefanr@s5r6.in-berlin.de>
Subject: Re: sbp2 problems/IO errors
In-Reply-To: <3DEF800D.3080306@pop.agri.ch>
MIME-Version: 1.0
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Thu Dec  5 16:24:04 2002
Content-Type: TEXT/plain; charset=us-ascii
Content-Transfer-Encoding: 8bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: linux1394-devel@lists.sourceforge.net
Cc: shawn@cpl.net, toa@pop.agri.ch, wcoekaer@wimmekes.net

On  4 Dec, Shawn Ramsey wrote:
[...]
> ieee1394: sbp2: sbp2util_allocate_request_packet - no packets available!
> ieee1394: sbp2: sbp2util_allocate_write_request_packet failed
[...]
> ieee1394: sbp2: aborting sbp2 command
> Write (10) 00 07 bf af 6f 00 00 f8 00
[...]
> The above errors all came when running 2.4.20 kernel, am back to 2.4.19 and
> no longer getting any errors except the unsolicited packet error below. When
> ir first came up, we got this once :
[...]
> ieee1394: sbp2: aborting sbp2 command
> Read (10) 00 09 75 28 b7 00 00 38 00

AFAIU, there went some optimizations into sbp2 between 2.4.19 and
2.4.20. They seem to have broken compatibility with numerous
SBP-2 devices that behaved very well before. These issues of sbp2
I refer to are typically cured by
# modprobe sbp2 sbp2_serialize_io=1

I can't say anything to the problem you noticed with 2.4.19. The
message is not that specific. Try the various spb2 parameters
here, too. You may also turn "excessive debug output" on for
ohci1394 and ieee1394 (warning: high load on log volume) and/or
#define CONFIG_IEEE1394_SBP2_DEBUG 2 in sbp2.c for further
research. (You want to do that on a spare machine instead of the
newsserver.)
-- 
Stefan Richter
-=====-=--=- ==-- --=-=
http://arcgraph.de/sr/




