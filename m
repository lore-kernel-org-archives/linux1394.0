From: Dan Maas <dmaas@maasdigital.com>
Subject: Re: rawiso update & documentation
Message-ID: <20021027171303.A19648@morpheus>
References: <20021025233437.A15431@morpheus>
Mime-Version: 1.0
In-Reply-To: <20021025233437.A15431@morpheus>; from dmaas@maasdigital.com on Fri, Oct 25, 2002 at 11:34:37PM -0400
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Sun Oct 27 14:14:02 2002
Content-Type: text/plain; charset=us-ascii
Content-Transfer-Encoding: 8bit
Content-Disposition: inline
List-Id: <linux1394-devel.lists.sourceforge.net>
To: linux1394-devel@lists.sourceforge.net
Cc: bcollins@debian.org

Ben, with your permission I'd like to start merging the kernel-side
rawiso code into trunk.

We are still discussing the libraw1394 user-space interface, but this
has no effect on the kernel interface or implementation.

The major steps in this merge will be:

1) add dma.h and dma.c - a small library of functions for dealing with
   DMA buffers (basically a facade/wrapper around the pci_dma_* API;
   these may be generally useful to other modules in the future)

2) add iso.h and iso.c, modify hosts.h - this is the kernel-side
   rawiso interface, which lives in the ieee1394 mid-layer

3) modify ohci1394.c - add OHCI implementation of the rawiso interface

4) modify raw1394.c - expose rawiso to user-space via raw1394

None of these changes should affect the behavior of existing ieee1394
code, with the one tiny exception of raw1394's poll() method. (and if
that modification is too contentious, I can avoid it at the cost of a
few extra syscalls in libraw1394).

Regards,
Dan



