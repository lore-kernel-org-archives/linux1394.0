Subject: Packet per buffer mode
From: Mathew Spencer <mxs@adv.sonybpe.com>
Message-Id: <1042115885.1750.10.camel@jeckle>
Mime-Version: 1.0
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Thu Jan  9 04:31:08 2003
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: "linux1394-devel@lists.sourceforge.net" <linux1394-devel@lists.sourceforge.net>

Hi all,
I am currently looking into making the eth1394 drivers able to
communicate with a windows rfc2734 compilant node.  As far as my initial
investigations have gone, all broadcast packets (such as 1394 arp) are
transmitted using the 1394 broadcast channel.  My understanding of the
current driver status requires that I set up an iso_recv context on this
channel in order to recieve these packets.

As the packets can be quite small (8 quadlets), and as the current iso
recv dma programs use buffer fill mode it takes a /very/ long time for
an interrupt to be recieved from the ochi device.

My question is, am I doing this in the correct way (ie seting up an
iso_recv program for the broadcast channel) or is there another way of
geting access to the packets as they arrive?  I know that I could use
the packet_per_buffer mode, but there seems to be a move away from this
method in the community.

Thanks for your time,

Mat



*************************************************************************
The information contained in this message or any of its
attachments may be privileged and confidential and intended 
for the exclusive use of the addressee. If you are not the
addressee any disclosure, reproduction, distribution or other
dissemination or use of this communication is strictly prohibited
*************************************************************************



