Message-ID: <c884160d0804120443k55e93821yfbb70583a4c79e20@mail.gmail.com>
Date: Sat, 12 Apr 2008 19:43:30 +0800
From: "=?GB2312?B?0uDvo7PC?=" <yizheng.chen@gmail.com>
Subject: some questions about the asynchonous transmission in libraw1394
MIME-Version: 1.0
Content-Type: text/plain; charset=ISO-8859-1
Content-Transfer-Encoding: 7bit
Content-Disposition: inline
List-Id: <linux1394-devel.lists.sourceforge.net>
To: linux1394-devel@lists.sourceforge.net

Hello!
    I am a rookie in 1394 development. I have found some helpful iso
transmission demo in this mailing list. But still have some questions
in using asynchonous transmission:

1)
I found the APIs for asynchonous read/write transactions invole an
argument "nodeaddr_t addr",e.g.,int raw1394_write (raw1394handle_t
handle, nodeid_t node, nodeaddr_t addr, size_t length, quadlet_t *
data); the nodeaddr_t addr is u_int64_t, the high 16 bits are the bus
addr and node id, the following 48 bits represent the node space. If
one wants to read/write to a specific CSR register, he could set the
addr to the corresponding offset. But if I just want to simply
transmit a data packet from one PC to another, just like using socket
primitive send/recv, how should I set the the following 48 bits?

2)
We often use our own numbers to represent the nodes, i.e.,
node1,node2,..., but the nodeid in the API is given in the bus
configuration and may not be the same as ours. We could use
raw1394_get_local_id, but how could we know the target nodeid to stuff
the argument "nodeid_t node"  when we use APIs?

Also, the nodeid may change after bus reset,. Thus, the pending
read/write transaction may abort. How could they redirect to the
corresponding node?

Could anyone give a simple asynchonous transmission demo just like
howdysend/howdyget for iso transmission? Thanks very much!



