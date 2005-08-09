Message-ID: <42F91EBE.7010603@s5r6.in-berlin.de>
From: Stefan Richter <stefanr@s5r6.in-berlin.de>
Reply-To: linux1394-devel@lists.sourceforge.net
MIME-Version: 1.0
Subject: Re: writing & receiving messages.
References: <533df3cf05080813481b79e270@mail.gmail.com>
In-Reply-To: <533df3cf05080813481b79e270@mail.gmail.com>
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Tue Aug  9 15:04:40 2005
Content-Type: text/plain; charset=us-ascii; format=flowed
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: linux1394-devel@lists.sourceforge.net

Michal Porzuczek wrote:
> When I read the description for the
> _write & _send functions it says that it sends data and then waits for
> a response. Is there a way to get the response?

AFAIU the response is caught by a message handler during 
raw1394_loop_iterate(). The application installs the handler with 
raw1394_set_tag_handler() beforehand. Or it simply uses the default 
handler plus callbacks that are registered in the tag which is passed to 
functions like raw1394_start_write().

See section 3.5 in libraw1394's documentation.

> Furthermore, the
> parameters include a nodeaddr_t and nodeid_t, I am wondering if the
> nodeid_t is just the id_node from the handler, and I was wondering
> also where I get hte nodeaddr_t from.

The argument nodeid_t node is of course the node ID of the device you 
want to send the request to. Node ID = bus ID << 6 | phy ID. bus ID = 
1023.  You get the target's node ID for example by scanning all nodes 
for their capabilities (read their config ROM and interpret it) or/and 
letting the user select one of the found devices.

The argument nodeaddr_t addr is the location within the CSR space of the 
target device where to read from or to write to. The address is usually 
given by the protocol spec you are implementing.
-- 
Stefan Richter
-=====-=-=-= =--- -=--=
http://arcgraph.de/sr/



