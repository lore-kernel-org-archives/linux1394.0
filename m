Message-ID: <3F76FF03.9040002@bitplanet.net>
From: =?ISO-8859-1?Q?Kristian_H=F8gsberg?= <krh@bitplanet.net>
MIME-Version: 1.0
Subject: [PATCH] Fixing various oddities...
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Sun Sep 28 08:34:04 2003
Content-Type: text/plain; charset=us-ascii; format=flowed
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Ben Collins <bcollins@debian.org>, Linux1394-Devel <linux1394-devel@lists.sourceforge.net>

Hi Ben,

The follwing patch cleans up a few oddities in the drivers:

- rename alloc_hpsb_packet() to hpsb_alloc_packet() and
free_hpsb_packet() to hpsb_free_packet().

- change hpsb_send_packet() and ohci_transmit() and lynx_transmit() to
use standard error return codes, i.e. 0 for success, negative errno code
on failure.

- move the PCI dependency to the PCILynx driver and the OHCI driver in
the Kconfig file.  Embedded systems without a PCI bus can still have a
ieee1394 driver.

Note: this patch depends on the sbp2 patch I sent previously.

regards,
Kristian





