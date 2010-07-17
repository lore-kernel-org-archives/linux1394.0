Date: Sat, 17 Jul 2010 19:32:20 +0200 (CEST)
From: Stefan Richter <stefanr@s5r6.in-berlin.de>
Subject: Re: PHY pinging test tool
In-Reply-To: <tkrat.540ce89bb6307428@s5r6.in-berlin.de>
Message-ID: <tkrat.b5b64c0b9e87e62a@s5r6.in-berlin.de>
References: <tkrat.59dee0979cf9dbb0@s5r6.in-berlin.de>
	<tkrat.506ae60f1ea3a97a@s5r6.in-berlin.de>
	<tkrat.540ce89bb6307428@s5r6.in-berlin.de>
MIME-Version: 1.0
Content-Type: TEXT/PLAIN; CHARSET=us-ascii
Content-Transfer-Encoding: 8bit
Content-Disposition: INLINE
List-Id: <linux1394-devel.lists.sourceforge.net>
To: linux1394-devel@lists.sourceforge.net

On 17 Jul, Stefan Richter wrote:
> /*
>  * Ping packet transmission test
>  *
>  * Usage:
>  *   - Compile with "gcc test-phy-pinging.c".
>  *   - Run with "sudo ./a.out /dev/fw*".
>  *   - It will print the ping time to all PHYs and exit.
>  */

Example outputs:

There is a pure beta bus on fw1 and a pure alpha bus at fw3.
I wonder about the differing ping times when a card pings itself.

fw0 and fw1 are Agere FW643 link/PHY, fw2 is a TI TSB82AA2 link + TI
PHY, fw3 is a VIA VT6306 link/PHY.

Card 3 is absent from this test:  It is a JMicron card whose PHY-link
interface is down since yesterday.  It apparently wants to be
power-cycled.

# ./a.out /dev/fw*
/dev/fw0: card 0, generation 58, 1 nodes, local phy_id 0, EUI-64 0814438400000389
PING - phy_id = 0, data = 00000000 (0.00 us)

/dev/fw1: card 1, generation 107, 11 nodes, local phy_id 10, EUI-64 0814438400000388
PING - phy_id = 0, data = 0000002d (0.92 us)
PING - phy_id = 1, data = 0000002d (0.92 us)
PING - phy_id = 2, data = 0000002d (0.92 us)
PING - phy_id = 3, data = 00000049 (1.49 us)
PING - phy_id = 4, data = 00000049 (1.49 us)
PING - phy_id = 5, data = 00000053 (1.69 us)
PING - phy_id = 6, data = 0000023c (11.64 us)
PING - phy_id = 7, data = 0000023c (11.64 us)
PING - phy_id = 8, data = 00000040 (1.30 us)
PING - phy_id = 9, data = 00000036 (1.10 us)
PING - phy_id = 10, data = 0000002d (0.92 us)

/dev/fw2: card 2, generation 1, 1 nodes, local phy_id 0, EUI-64 080028560000319b
PING - phy_id = 0, data = 0000000a (0.20 us)

/dev/fw3: card 4, generation 16, 7 nodes, local phy_id 6, EUI-64 00110600000041cc
PING - phy_id = 0, data = 0000003d (1.24 us)
PING - phy_id = 1, data = 00000044 (1.38 us)
PING - phy_id = 2, data = 00000037 (1.12 us)
PING - phy_id = 3, data = 0000003f (1.28 us)
PING - phy_id = 4, data = 00000034 (1.06 us)
PING - phy_id = 5, data = 00000033 (1.04 us)
PING - phy_id = 6, data = 0000001c (0.57 us)

/dev/fw4: Not a local node

/dev/fw5: Not a local node

/dev/fw6: Not a local node

# while true; do ./a.out /dev/fw3; sleep .2; done/dev/fw3: card 4, generation 16, 7 nodes, local phy_id 6, EUI-64 00110600000041cc
PING - phy_id = 0, data = 0000003f (1.28 us)
PING - phy_id = 1, data = 00000044 (1.38 us)
PING - phy_id = 2, data = 00000038 (1.14 us)
PING - phy_id = 3, data = 0000003f (1.28 us)
PING - phy_id = 4, data = 00000034 (1.06 us)
PING - phy_id = 5, data = 00000033 (1.04 us)
PING - phy_id = 6, data = 0000001c (0.57 us)

/dev/fw3: card 4, generation 16, 7 nodes, local phy_id 6, EUI-64 00110600000041cc
PING - phy_id = 0, data = 0000003e (1.26 us)
PING - phy_id = 1, data = 00000045 (1.40 us)
PING - phy_id = 2, data = 00000038 (1.14 us)
PING - phy_id = 3, data = 0000003f (1.28 us)
PING - phy_id = 4, data = 00000034 (1.06 us)
PING - phy_id = 5, data = 00000033 (1.04 us)
PING - phy_id = 6, data = 0000001c (0.57 us)

/dev/fw3: card 4, generation 16, 7 nodes, local phy_id 6, EUI-64 00110600000041cc
PING - phy_id = 0, data = 0000003e (1.26 us)
PING - phy_id = 1, data = 00000044 (1.38 us)
PING - phy_id = 2, data = 00000039 (1.16 us)
PING - phy_id = 3, data = 0000003f (1.28 us)
PING - phy_id = 4, data = 00000034 (1.06 us)
PING - phy_id = 5, data = 00000033 (1.04 us)
PING - phy_id = 6, data = 0000001c (0.57 us)

/dev/fw3: card 4, generation 16, 7 nodes, local phy_id 6, EUI-64 00110600000041cc
PING - phy_id = 0, data = 0000003d (1.24 us)
PING - phy_id = 1, data = 00000044 (1.38 us)
PING - phy_id = 2, data = 00000038 (1.14 us)
PING - phy_id = 3, data = 0000003e (1.26 us)
PING - phy_id = 4, data = 00000033 (1.04 us)
PING - phy_id = 5, data = 00000033 (1.04 us)
PING - phy_id = 6, data = 0000001c (0.57 us)

/dev/fw3: card 4, generation 16, 7 nodes, local phy_id 6, EUI-64 00110600000041cc
PING - phy_id = 0, data = 0000003e (1.26 us)
PING - phy_id = 1, data = 00000043 (1.36 us)
PING - phy_id = 2, data = 00000037 (1.12 us)
PING - phy_id = 3, data = 0000003e (1.26 us)
PING - phy_id = 4, data = 00000034 (1.06 us)
PING - phy_id = 5, data = 00000033 (1.04 us)
PING - phy_id = 6, data = 0000001c (0.57 us)

^C

-- 
Stefan Richter
-=====-==-=- -=== =---=
http://arcgraph.de/sr/




