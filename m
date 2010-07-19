Message-ID: <4C4456AD.1040705@s5r6.in-berlin.de>
Date: Mon, 19 Jul 2010 15:44:13 +0200
From: Stefan Richter <stefanr@s5r6.in-berlin.de>
MIME-Version: 1.0
Subject: Re: PHY pinging test tool
References: <tkrat.59dee0979cf9dbb0@s5r6.in-berlin.de>	<tkrat.506ae60f1ea3a97a@s5r6.in-berlin.de>	<tkrat.540ce89bb6307428@s5r6.in-berlin.de>
	<tkrat.b5b64c0b9e87e62a@s5r6.in-berlin.de>
	<4C443B64.6020001@ladisch.de>
In-Reply-To: <4C443B64.6020001@ladisch.de>
Content-Type: text/plain; charset=ISO-8859-1
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Clemens Ladisch <clemens@ladisch.de>
Cc: linux1394-devel@lists.sourceforge.net

Clemens Ladisch wrote:
> Stefan Richter wrote:
>> I wonder about the differing ping times when a card pings itself.
[...]
> Apparently, the hardware didn't count at all.  I'd guess that the PHY
> didn't bother to send anything because no port is connected, and that
> this prevented the timer from running.
[...]
> to summarize:
> 00 FW643 (not connected)
> 0a TSB82AA2+PHY (not connected)
> 1c VT630x
> 1e XIO2200A (connected)
> 24 XIO2200A (not connected)
> 2d FW643 (connected)

A small update to this summary:

  FW643 = phy pinging broken

I just tested the following topology:
FW643 link & phy -- 1394a 6-port PHY -- 6x 1394b 3-port PHY

Phy IDs:
7 -- 6 -- 5 -- 4 -- 3 -- 1 -- 0
                    |
                    2

Test tool ran with circa 1/ seconds pauses:

/dev/fw1: card 1, generation 3, 8 nodes, local phy_id 7, EUI-64
0814438400000388
PING - phy_id = 0, data = 00000000 (0.00 us)
PING - phy_id = 1, data = 00000000 (0.00 us)
PING - phy_id = 2, data = 0000004f (1.61 us)
PING - phy_id = 3, data = 0000004e (1.59 us)
PING - phy_id = 4, data = 0000004e (1.59 us)
PING - phy_id = 5, data = 0000003a (1.18 us)
PING - phy_id = 6, data = 00000032 (1.02 us)
PING - phy_id = 7, data = 0000021d (11.01 us)

/dev/fw1: card 1, generation 3, 8 nodes, local phy_id 7, EUI-64
0814438400000388
PING - phy_id = 0, data = 0000021d (11.01 us)
PING - phy_id = 1, data = 0000021d (11.01 us)
PING - phy_id = 2, data = 0000021d (11.01 us)
PING - phy_id = 3, data = 0000004e (1.59 us)
PING - phy_id = 4, data = 0000021d (11.01 us)
PING - phy_id = 5, data = 0000003b (1.20 us)
PING - phy_id = 6, data = 00000031 (1.00 us)
PING - phy_id = 7, data = 00000025 (0.75 us)

/dev/fw1: card 1, generation 3, 8 nodes, local phy_id 7, EUI-64
0814438400000388
PING - phy_id = 0, data = 00000025 (0.75 us)
PING - phy_id = 1, data = 0000021d (11.01 us)
PING - phy_id = 2, data = 0000021d (11.01 us)
PING - phy_id = 3, data = 0000004f (1.61 us)
PING - phy_id = 4, data = 00000045 (1.40 us)
PING - phy_id = 5, data = 0000003b (1.20 us)
PING - phy_id = 6, data = 00000032 (1.02 us)
PING - phy_id = 7, data = 0000021d (11.01 us)

dev/fw1: card 1, generation 3, 8 nodes, local phy_id 7, EUI-64
0814438400000388
PING - phy_id = 0, data = 00000025 (0.75 us)
PING - phy_id = 1, data = 00000025 (0.75 us)
PING - phy_id = 2, data = 00000025 (0.75 us)
PING - phy_id = 3, data = 0000021d (11.01 us)
PING - phy_id = 4, data = 0000021d (11.01 us)
PING - phy_id = 5, data = 0000003b (1.20 us)
PING - phy_id = 6, data = 00000031 (1.00 us)
PING - phy_id = 7, data = 00000025 (0.75 us)


Then, test tool modified from ioctl/ioctl/.../read/read/... to
ioctl/read/ioctl/read/...:

/dev/fw1: card 1, generation 3, 8 nodes, local phy_id 7, EUI-64
0814438400000388
PING - phy_id = 0, data = 00000025 (0.75 us)
PING - phy_id = 1, data = 00000025 (0.75 us)
PING - phy_id = 2, data = 00000025 (0.75 us)
PING - phy_id = 3, data = 00000025 (0.75 us)
PING - phy_id = 4, data = 00000025 (0.75 us)
PING - phy_id = 5, data = 00000025 (0.75 us)
PING - phy_id = 6, data = 00000025 (0.75 us)
PING - phy_id = 7, data = 00000025 (0.75 us)

/dev/fw1: card 1, generation 3, 8 nodes, local phy_id 7, EUI-64
0814438400000388
PING - phy_id = 0, data = 00000025 (0.75 us)
PING - phy_id = 1, data = 00000025 (0.75 us)
PING - phy_id = 2, data = 00000025 (0.75 us)
PING - phy_id = 3, data = 0000021d (11.01 us)
PING - phy_id = 4, data = 0000021d (11.01 us)
PING - phy_id = 5, data = 0000021d (11.01 us)
PING - phy_id = 6, data = 0000021d (11.01 us)
PING - phy_id = 7, data = 0000021d (11.01 us)

/dev/fw1: card 1, generation 3, 8 nodes, local phy_id 7, EUI-64
0814438400000388
PING - phy_id = 0, data = 0000021d (11.01 us)
PING - phy_id = 1, data = 0000021d (11.01 us)
PING - phy_id = 2, data = 0000021d (11.01 us)
PING - phy_id = 3, data = 0000021d (11.01 us)
PING - phy_id = 4, data = 0000021d (11.01 us)
PING - phy_id = 5, data = 0000021d (11.01 us)
PING - phy_id = 6, data = 0000021d (11.01 us)
PING - phy_id = 7, data = 0000021d (11.01 us)


Reverted the tool to ioctl/ioctl/.../read/read/... as posted, plugged
everything into a TSB82AA2 + TSB81BA3? based card; PHY IDs distributed
as before:

/dev/fw2: card 2, generation 10, 8 nodes, local phy_id 7, EUI-64
080028560000319b
PING - phy_id = 0, data = 0000004e (1.59 us)
PING - phy_id = 1, data = 00000046 (1.42 us)
PING - phy_id = 2, data = 00000046 (1.42 us)
PING - phy_id = 3, data = 0000003a (1.18 us)
PING - phy_id = 4, data = 00000030 (0.98 us)
PING - phy_id = 5, data = 00000028 (0.81 us)
PING - phy_id = 6, data = 0000001a (0.53 us)
PING - phy_id = 7, data = 00000012 (0.37 us)

/dev/fw2: card 2, generation 10, 8 nodes, local phy_id 7, EUI-64
080028560000319b
PING - phy_id = 0, data = 0000004e (1.59 us)
PING - phy_id = 1, data = 00000044 (1.38 us)
PING - phy_id = 2, data = 00000044 (1.38 us)
PING - phy_id = 3, data = 0000003a (1.18 us)
PING - phy_id = 4, data = 00000032 (1.02 us)
PING - phy_id = 5, data = 00000028 (0.81 us)
PING - phy_id = 6, data = 0000001a (0.53 us)
PING - phy_id = 7, data = 00000012 (0.37 us)

/dev/fw2: card 2, generation 10, 8 nodes, local phy_id 7, EUI-64
080028560000319b
PING - phy_id = 0, data = 00000050 (1.63 us)
PING - phy_id = 1, data = 00000044 (1.38 us)
PING - phy_id = 2, data = 00000042 (1.34 us)
PING - phy_id = 3, data = 0000003a (1.18 us)
PING - phy_id = 4, data = 00000030 (0.98 us)
PING - phy_id = 5, data = 00000026 (0.77 us)
PING - phy_id = 6, data = 0000001a (0.53 us)
PING - phy_id = 7, data = 00000012 (0.37 us)


I get the same on this TI card if I modify the tool again to
ioctl/read/ioctl/read/...

Note how the ping times on the TI card descend with decreasing
topological distance between target PHY and local node, whereas the ping
times on the FW643 card are everything but monotonic.
-- 
Stefan Richter
-=====-==-=- -=== =--==
http://arcgraph.de/sr/



