Message-ID: <4DC960B2.40406@ladisch.de>
Date: Tue, 10 May 2011 17:58:42 +0200
From: Clemens Ladisch <clemens@ladisch.de>
MIME-Version: 1.0
Subject: [PATCH RFC 0/3] call dma_sync_* on the streaming DMA mappings for
	iso packets
Content-Type: text/plain; charset=us-ascii
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Stefan Richter <stefanr@s5r6.in-berlin.de>, "B.J. Buchalter" <bj@mhlabs.com>
Cc: linux1394-devel@lists.sourceforge.net

The isochronous packet buffers use streaming DMA mappings, so on non-
coherent architectures (see the list below), we have to call the
dma_sync_* functions at the proper time to ensure that the packet data
does not get corrupted.  (Apparently, there was not much testing on
those architectures.)

This patch set adds these calls.

I'm not quite sure how to handle this in the cdev API: adding an ioctl
for synchronizing would extend the API (and it would be easy to forget
the call because nobody tests outside of x86 anyway), but using coherent
mappings would disable caching on non-coherent arches and thus kill the
performance.  There are two alternative patches, 3a and 3b.  :)

(But then nobody uses non-coherent architectures anyway.
 Oh, and just by the way:
 B.J., are you using ARM7 or ARMv7?  Which CPU?
 Does your arch define CONFIG_ARM_DMA_MEM_BUFFERABLE?)

==========

coherent: most 64-bit architectures (Alpha, Itanic, MIPS, PowerPC,
          SPARC, x86), 32-bit x86, and some ARMs

not coherent: most 32-bit architectures

MN10300, SuperH, 32-bit SPARC, TILE64, and Xtensa do funny things in
dma_alloc_coherent (such as requiring that the _virtual_ address is in
a specific range), so I could not find out how to implement coherent
mappings and dropped them (in patch 3a).

AVR32, Blackfin, CRIS, H8/300, M32R, S/390, SCORE, and UML have no MMU,
PCI, or FireWire support.



