From: Olaf Hering <olh@suse.de>
Subject: Re: [PATCH 5/7 take_2] sbp2: automatically handle absence of physical dma
Message-ID: <20060423152853.GA9349@suse.de>
References: <tkrat.2c541162432ec304@s5r6.in-berlin.de> <tkrat.d2b95bbf82be6a24@s5r6.in-berlin.de> <tkrat.ef33717d71fc154f@s5r6.in-berlin.de> <tkrat.5d1131fcb6dea1ed@s5r6.in-berlin.de> <tkrat.2aeb5521500e946a@s5r6.in-berlin.de> <tkrat.356fa0c3b60700b2@s5r6.in-berlin.de> <tkrat.46f8aee33a3b15fe@s5r6.in-berlin.de> <20060423130313.GA6888@suse.de> <444B991B.4030908@s5r6.in-berlin.de>
Mime-Version: 1.0
In-Reply-To: <444B991B.4030908@s5r6.in-berlin.de>
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Sun Apr 23 08:30:05 2006
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: 8bit
Content-Disposition: inline
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Stefan Richter <stefanr@s5r6.in-berlin.de>
Cc: linux1394-devel@lists.sourceforge.net, Jody McIntyre <scjody@modernduck.com>

 On Sun, Apr 23, Stefan Richter wrote:

> >I see both nowhere defined,
> >but virt_to_bus used in a pmac specific network driver (mace.ko).
> 
> What about include/asm-ppc/io.h?

That one is for 32bit, and also included with ARCH=powerpc. But with the
g5_defconfig I get (plain 2.6.17-rc2):

  CC [M]  drivers/ieee1394/sbp2.o
/home/olaf/kernel/olh/ppc64/linux-2.6.17-rc2/drivers/ieee1394/sbp2.c: In function #sbp2_handle_physdma_write#:
/home/olaf/kernel/olh/ppc64/linux-2.6.17-rc2/drivers/ieee1394/sbp2.c:1042: warning: implicit declaration of function #bus_to_virt#
/home/olaf/kernel/olh/ppc64/linux-2.6.17-rc2/drivers/ieee1394/sbp2.c:1042: warning: passing argument 1 of #memcpy# makes pointer from integer without a cast
/home/olaf/kernel/olh/ppc64/linux-2.6.17-rc2/drivers/ieee1394/sbp2.c: In function #sbp2_handle_physdma_read#:
/home/olaf/kernel/olh/ppc64/linux-2.6.17-rc2/drivers/ieee1394/sbp2.c:1060: warning: passing argument 2 of #memcpy# makes pointer from integer without a cast

Any pcilynx doesnt seem to work anyway, at least not on Apple G3 Macs.
Have to try it again with a more recent kernel.



