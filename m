From: Dan Maas <dmaas@maasdigital.com>
Subject: PCILynx implementors - please!
Message-ID: <20030716134546.A28206@morpheus>
Mime-Version: 1.0
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Wed Jul 16 10:48:40 2003
Content-Type: text/plain; charset=us-ascii
Content-Transfer-Encoding: 8bit
Content-Disposition: inline
List-Id: <linux1394-devel.lists.sourceforge.net>
To: linux1394-devel@lists.sourceforge.net

Hi all - Is anyone actively working on the PCILynx driver? I ask
because I am working on an update of the rawiso DMA mechanisms, based
on the patch by Alex Neundorf. I prefer not to use this patch in its
original form since its interface is very OHCI-specific. But, I am
still planning to add the concept of packet-based vs. buffer-based ISO
reception. What I need to know is, does the PCILynx support anything
remotely like this? There is no rawiso implementation for PCILynx
right now, but I don't want the API changes to prevent one from being
written.

By "packet-based" mode I mean an interrupt is triggered once every N
packets received. Whereas in "buffer-based" mode an interrupt is
triggered once every N bytes of data are received. (where N is chosen
by the user)

I suppose at worst the PCILynx could only work in packet-based mode,
but hopefully it has some way to support buffer-based reception.

Regards,
Dan



