Message-ID: <4C443B64.6020001@ladisch.de>
Date: Mon, 19 Jul 2010 13:47:48 +0200
From: Clemens Ladisch <clemens@ladisch.de>
MIME-Version: 1.0
Subject: Re: PHY pinging test tool
References: <tkrat.59dee0979cf9dbb0@s5r6.in-berlin.de>	<tkrat.506ae60f1ea3a97a@s5r6.in-berlin.de>	<tkrat.540ce89bb6307428@s5r6.in-berlin.de>
	<tkrat.b5b64c0b9e87e62a@s5r6.in-berlin.de>
In-Reply-To: <tkrat.b5b64c0b9e87e62a@s5r6.in-berlin.de>
Content-Type: text/plain; charset=us-ascii
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Stefan Richter <stefanr@s5r6.in-berlin.de>
Cc: linux1394-devel@lists.sourceforge.net

Stefan Richter wrote:
> I wonder about the differing ping times when a card pings itself.

OHCI:
| The Ping timer begins counting from zero immediately after the last
| bit of each transmitted packet is delivered from the link to the PHY.
| (For controllers that implement the IEEE1394a standardized PHY/Link
| interface, the timer would start with the first HOLD or IDLE driven
| by the link after each transmitted packet.) The Ping timer stops
| counting at the earliest of either data reception or an indication of
| a subaction gap. (For controllers that implement the IEEE1394a
| standardized PHY/Link interface, the timer stops with the first of
| either a RECEIVE indication from the PHY, or a STATUS transfer
| indicating a subaction gap.)

I don't know if the PHY is allowed or required to RECEIVE for a ping
packet that is sent to itself.

> fw0 and fw1 are Agere FW643 link/PHY
> /dev/fw0: card 0, generation 58, 1 nodes, local phy_id 0, EUI-64 0814438400000389
> PING - phy_id = 0, data = 00000000 (0.00 us)

Apparently, the hardware didn't count at all.  I'd guess that the PHY
didn't bother to send anything because no port is connected, and that
this prevented the timer from running.

> ...

TI XIO2200A link/PHY:
/dev/fwti: card 0, generation 1, 1 nodes, local phy_id 0, EUI-64 00804100003a2d29
PING - phy_id = 0, data = 00000024 (0.73 us)

when actually connected to some other device:
/dev/fwti: card 0, generation 177, 2 nodes, local phy_id 0, EUI-64 00804100003a2d29
PING - phy_id = 0, data = 00000024 (0.73 us)
PING - phy_id = 1, data = 0000001e (0.61 us)

> fw3 is a VIA VT6306 link/PHY
> /dev/fw3: card 4, generation 16, 7 nodes, local phy_id 6, EUI-64 00110600000041cc
> PING - phy_id = 6, data = 0000001c (0.57 us)

same here, VT6308:
/dev/fwvia: card 1, generation 1, 1 nodes, local phy_id 0, EUI-64 001e8c000028edf2
PING - phy_id = 0, data = 0000001c (0.57 us)


to summarize:
00 FW643 (not connected)
0a TSB82AA2+PHY (not connected)
1c VT630x
1e XIO2200A (connected)
24 XIO2200A (not connected)
2d FW643 (connected)


Regards,
Clemens



