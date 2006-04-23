From: Olaf Hering <olh@suse.de>
Subject: Re: [PATCH 5/7 take_2] sbp2: automatically handle absence of physical dma
Message-ID: <20060423130313.GA6888@suse.de>
References: <tkrat.2c541162432ec304@s5r6.in-berlin.de> <tkrat.d2b95bbf82be6a24@s5r6.in-berlin.de> <tkrat.ef33717d71fc154f@s5r6.in-berlin.de> <tkrat.5d1131fcb6dea1ed@s5r6.in-berlin.de> <tkrat.2aeb5521500e946a@s5r6.in-berlin.de> <tkrat.356fa0c3b60700b2@s5r6.in-berlin.de> <tkrat.46f8aee33a3b15fe@s5r6.in-berlin.de>
Mime-Version: 1.0
In-Reply-To: <tkrat.46f8aee33a3b15fe@s5r6.in-berlin.de>
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Sun Apr 23 06:04:03 2006
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: 8bit
Content-Disposition: inline
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Stefan Richter <stefanr@s5r6.in-berlin.de>
Cc: linux1394-devel@lists.sourceforge.net, Jody McIntyre <scjody@modernduck.com>

 On Sun, Apr 23, Stefan Richter wrote:


>  	memcpy(bus_to_virt((u32) addr), data, length);

Documentation/DMA-mapping.txt:651:It is planned to completely remove virt_to_bus() and bus_to_virt() as

This will likely break compile on powerpc. I see both nowhere defined,
but virt_to_bus used in a pmac specific network driver (mace.ko).



