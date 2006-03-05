Message-ID: <440AF387.20007@s5r6.in-berlin.de>
From: Stefan Richter <stefanr@s5r6.in-berlin.de>
MIME-Version: 1.0
Subject: Re: Setting BusID
References: <BasiliX-1.1.0-114105379244031960896fc@charon.bcc.bilkent.edu.tr>
In-Reply-To: <BasiliX-1.1.0-114105379244031960896fc@charon.bcc.bilkent.edu.tr>
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Sun Mar  5 16:39:43 2006
Content-Type: text/plain; charset=us-ascii; format=flowed
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: polat@ee.bilkent.edu.tr
Cc: linux1394-devel@lists.sourceforge.net

polat@ee.bilkent.edu.tr wrote on 2006-02-27:
> Is there any way to set the busID of the handle (in other 
> words 1394 card)? Or by default each of the handles has the 
> busID 0x3FF?

You are probably referring to using the libraw1394 API. I don't fully 
understand your question.

Don't confuse these three different concepts:

  - libraw1394's "handle":
    a context within which a thread uses libraw1394

  - libraw1394's "port":
    a local bus adapter card, or more precisely a local link

  - IEEE 1394's "bus ID":
    part of an IEEE 1394 address
    (most significant part within a "node ID" which is in turn the most
    significant part within an IEEE 1394 address)

Some more comments on "bus ID":

On a single 1394 bus, all nodes address each other with a bus ID of 
0x3ff. If separate 1394 buses are connected via 1394.1 bridges, requests 
to and responses from nodes on a different bus contain a bus ID other 
than 0x3ff within the target address or source address.

Note that the documentation included in libraw1394 up to v1.2.0 contains 
misleading terminology WRT node IDs. (Chapter "Short Introduction into 
IEEE 1394" section "Bus Structure".) The documentation of the SVN 
version of libraw1394 contains a different wording which is hopefully 
clearer.

Libraw1394's API, for example raw1394_write, requires the users to 
supply *target* addresses split into two parts:
  - the node ID,
  - the address within the target node's address space.
The node ID is expected to be the concatenation of bus ID and phy ID. 
You always supply a bus ID of 0x3ff unless you are addressing nodes 
behind a 1394.1 bridge.

Libraw1394 relies on the kernel to set the bus ID in the *source* ID of 
a request. The Linux kernel currently supports only 0x3ff as bus ID 
within source IDs of requests. (I don't know if this means we had no 
1394.1 support.)
-- 
Stefan Richter
-=====-=-==- --== --=-=
http://arcgraph.de/sr/



