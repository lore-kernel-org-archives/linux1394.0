Message-ID: <48014936.1080701@s5r6.in-berlin.de>
Date: Sun, 13 Apr 2008 01:43:50 +0200
From: Stefan Richter <stefanr@s5r6.in-berlin.de>
MIME-Version: 1.0
Subject: Re: some questions about the asynchonous transmission in libraw1394
References: <c884160d0804120443k55e93821yfbb70583a4c79e20@mail.gmail.com>
In-Reply-To: <c884160d0804120443k55e93821yfbb70583a4c79e20@mail.gmail.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 8bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: =?UTF-8?B?5Lqm6ZOu6ZmI?= <yizheng.chen@gmail.com>
Cc: linux1394-devel@lists.sourceforge.net

亦铮陈 wrote:
> 1)
> I found the APIs for asynchonous read/write transactions invole an
> argument "nodeaddr_t addr",e.g.,int raw1394_write (raw1394handle_t
> handle, nodeid_t node, nodeaddr_t addr, size_t length, quadlet_t *
> data); the nodeaddr_t addr is u_int64_t, the high 16 bits are the bus
> addr and node id, the following 48 bits represent the node space. If
> one wants to read/write to a specific CSR register, he could set the
> addr to the corresponding offset. But if I just want to simply
> transmit a data packet from one PC to another, just like using socket
> primitive send/recv, how should I set the the following 48 bits?

Asynchronous requests cannot be just directed to a node.  They have to 
be directed to a specific offset in the address space of the node.  Vice 
versa, the responder has to offer a address range (of the size of one or 
more quadlets) to which other nodes may send requests to.  And the 
requester has to know where these address ranges are.

This is a fundamental requirement from IEEE 1212.  There is no default 
catch-all address offset.

> 2)
> We often use our own numbers to represent the nodes, i.e.,
> node1,node2,..., but the nodeid in the API is given in the bus
> configuration and may not be the same as ours. We could use
> raw1394_get_local_id, but how could we know the target nodeid to stuff
> the argument "nodeid_t node"  when we use APIs?
> 
> Also, the nodeid may change after bus reset,. Thus, the pending
> read/write transaction may abort. How could they redirect to the
> corresponding node?

The transaction _will_ actually always be aborted if a bus reset happens 
before the transaction was completed.  The application layer software 
which initiated the request has to determine whether to retry the 
transaction.

To map node IDs to actual nodes, libraw1394 clients have to re-read the 
bus info block of each node on the bus after each bus reset.  This is 
quite inefficient and awkward, considering that the kernel already does 
the same.  But that's how the raw1394 kernel-to-userspace ABI was designed.

The ABI of the new alternative firewire-core driver is different: 
Instead of one character device file for the whole bus (even for all 
buses on this PC), one character device file for each node is created 
(for each node with active link layer and valid configuration ROM in 
general ROM format).  The firewire-core tracks which node belongs to 
which device file, across bus resets.  If a client opened a device file,
it can rest assured that it will always talk to the same node through 
this device file.  However it will still have to react in one way or 
another if a transaction failed due to an intermediate bus reset.  The 
kernel cannot just retry the transaction for the client, because the 
application-level protocol may require a different action that a mere retry.

> Could anyone give a simple asynchonous transmission demo just like
> howdysend/howdyget for iso transmission? Thanks very much!

I don't know of examples which directly and simply demonstrate what you 
want to do.

However, there is testlibraw (in the libraw1394 source distribution) 
which uses a special case of address range mapping: an FCP handler, 
listening on FCP command and FCP response registers.  FCP is a control 
protocol used by the AV/C protocols, specified in IEC 61883-1.  One 
thing about FCP which is very simple is that is uses just two registers 
at fixed addresses:  FCP_COMMAND at ffff,f000,0b00 and FCP_RESPONSE at 
ffff,f000,0d00.  I believe the size of these registers is 512 bytes 
each.  --- This comes close to what you want to do, but alas it uses the 
special FCP functions of libraw1394 instead of the generic address range 
mapping functions.

AN then there is Endpoint (from Oracle) which implements an SBP-2 
target.  In particular, it implements
   - creation of configuration ROM entries to announce to other nodes
     where they find registers,
   - address range mapping for these registers (i.e. listening for
     requests to these registers, and handling the requests),
   - read requests to the initiator's config ROM, read and write requests
     to the SBP-2 initiator's buffers, and write requests to the
     initiator's status register.
SBP-2 is, as you certainly know, a protocol to transport SCSI commands, 
data, and status --- or protocols similar to SCSI --- over FireWire.
-- 
Stefan Richter
-=====-==--- -=-- -==-=
http://arcgraph.de/sr/



