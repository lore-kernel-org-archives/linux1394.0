Subject: A question for the rawiso and OHCI experts
From: Steve Kinneberg <kinnebergsteve@acmsystems.com>
Message-Id: <1051740977.589.3352.camel@stevek>
Mime-Version: 1.0
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Wed Apr 30 15:17:06 2003
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Dan Maas <dmaas@maasdigital.com>, Linux1394dev <linux1394-devel@lists.sourceforge.net>

I'm trying to improve some of the stability of eth1394 a bit as well.  I
can reliably reproduce the problem described below with the latest SVN
linux-2.4 branch.

The scenario is as follows:

Box A is an x86 (Athlon XP 1700+) and Box B is PowerPC (IBM 405 walnut
board).  Box A runs an ftp server.  Box B runs an ftp client.  Box B
downloads large file (uncompressed Linux 2.5 tarball) from Box A. 
During ftp transfer, Box B send ARP request via GASP format packet.  Box
A responds to ARP request also via GASP format packet.  The problem is
that Box B reports "ohci1394_0: IR DMA error - OHCI error code 0x10"
repeated 7 times in a row.  When the iso data handler in eth1394 wakes
up, hpsb_iso_n_ready() reports that 8 packets a ready to be read when in
reality only, one packet was received.  The eth1394 code the tries to
loop through 8 packets but but some time after handling the first
packet, iso->data_buf.kvirt + info->offset points to an invalid address
and causes a kernel oops.

The number of times the error message is printed is directly related to
the number of packet that are reported ready and the number of packet
reported ready is exactly the number of buffers is setup with
hpsb_iso_recv_init().  That is: I did a test with 16 buffers rather than
8 and got 15 error message and "16 ready packets".

Another thing to note is that I tried looking up event code 0x10 in the
OHCI spec, and I could only find that code 0x10 is reserved.

Any insight that anyone could provide would be helpful.

Also, does anyone know what problems may be caused if a packet's data
buffer crosses a page boundary when sending it via async transmit?  I'm
seeing this happen on occasion when testing my link fragmentation
changes which uses sk_buff's memory for the packet data.  This is a
separate issue from the main one above.  (I can post an updated link
fragmentation patch for eth1394 for anyone who's interested.)

Thanks for any help anyone can provide.
-- 
Steve Kinneberg
ACM Systems
3034 Gold Canal Drive
Rancho Cordova, CA  95670
Phone: (916) 463-7987
Email: kinnebergsteve@acmsystems.com




