From: LYChen@ITRI.ORG.TW
Subject: bug in libavc1394
Message-ID: <OFACA64B6F.487B9B5E-ON48256C6B.00106A92-48256C6B.00122B25@itri.org.tw>
MIME-Version: 1.0
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Thu Nov  7 21:01:01 2002
Content-type: text/plain; charset=us-ascii
Content-Transfer-Encoding: 8bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: linux1394-devel@lists.sourceforge.net
Cc: joe@ITRI.ORG.TW


Hi, I am the first time to propose here.

I wrote a program using libavc1394-0.3.1 and libraw1394-0.9.0
in Linux kernel 2.4.18 to send AVC commands to an AVC device.
When I tested my program, it sometimes hanged. I found that
this situation always happened when two interrupts occured
successively. These two interrupts are "Got RSPkt interrupt"
and "Got RQPkt interrupt". These are messages in ohci1394.c.
They indicate "got Response Packet" and "got Request Packet"
respectively. I will describe the reason below.

When the program used "avc1394_transaction_block" (I used
avc1394_transaction_block in my program), it would call
"avc1394_send_command_block" (avc1394_simple.c line 135).
Then the program finally called the system call "write" to
send the packet, and called "raw1394_loop_iterate" to wait for
the response packet. (See "raw1394_write" in
libraw1394-0.9.0/src/readwrite.c)

If those two interrupts occured successively, the 1394 driver
would process the latter interrupt first. This interrupt indicate
that we got the write request packet sent by the AVC devcie with
AVC response data. Therefore the AVC response data would be
stored in g_fcp_response first. Next, it would process the former
interrupt which indicate that we got write response packet, and
the procedure would return to "avc1394_transaction_block". Then
the program called "raw1394_loop_iterate" (avc1394_simple.c
line 141) to wait for AVC response data. But the data has gotten,
so the program would hang in the system call "read".
(/libraw1394-0.9.0/src/eventloop.c line 25) (It would call
"raw1394_read" in ieee1394/raw1394.c, and hanged at line 392)

We added some code as below to fix this bug.

avc1394_simple.c :

quadlet_t avc1394_transaction (raw1394handle_t handle, nodeid_t node,
                           quadlet_t quadlet, int retry)
{
      .....
      do {
            .....
      }

+     if(g_fcp_response[0] == 0) {
            raw1394_loop_iterate(handle);
+     }

quadlet_t *avc1394_transaction_block (raw1394handle_t handle, nodeid_t
node,
                                  quadlet_t *buf, int len, int retry)
{
      .....
      do {
            .....
      }

+     if(g_fcp_response[0] == 0) {
            raw1394_loop_iterate(handle);
+     }







