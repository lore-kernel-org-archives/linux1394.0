Message-ID: <4C7F8D57.4070305@ladisch.de>
Date: Thu, 02 Sep 2010 13:41:11 +0200
From: Clemens Ladisch <clemens@ladisch.de>
MIME-Version: 1.0
Subject: OHCI DMA 'page' sizes?
Content-Type: text/plain; charset=us-ascii
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: linux1394-devel@lists.sourceforge.net

Hi,

the To_Do Wiki page says that in some OHCI chips, the DMA units' page
size appears to be restricted to 4096 bytes.

The PCI Express 1.1 specification says:
| Requests must not specify an Address/Length combination which causes
| a Memory Space access to cross a 4-KB boundary.

OHCI does not use paging, so could it be possible that these chips do
not align PCI Express requests correctly?

I have not been able to find a similar restriction in the PCI spec.

Which chips have this problem?


Regards,
Clemens



