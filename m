From: Ivan Milicin <ivanm@fx.ro>
Reply-To: ivanm@fx.ro
Subject: sbp2 isue in config-rom branch
Message-ID: <Pine.LNX.4.44.0401231510180.3103-100000@c-12-118.fx.ro>
MIME-Version: 1.0
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Fri Jan 23 05:26:00 2004
Content-Type: TEXT/PLAIN; charset=US-ASCII
Content-Transfer-Encoding: 8bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: linux1394-devel@lists.sourceforge.net

It looks that the problem is caused in csr1212_parse_bus_info_block
by crc1212_crc16 or crc1212_fsft_crc16, both return different values from 
bi->crc.

If I comment this checks I can see the sbp2 device.

Ivan




