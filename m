From: "Randy.Dunlap" <rddunlap@osdl.org>
Subject: Fw: Re: Linux 2.6.9-rc1: debug build problem
Message-Id: <20040825083404.0825285d.rddunlap@osdl.org>
Mime-Version: 1.0
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Wed Aug 25 08:37:04 2004
Content-Type: text/plain; charset=US-ASCII
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: linux1394-devel@lists.sourceforge.net
Cc: cfriesen@nortelnetworks.com

(moving to linux1394-devel:)


Begin forwarded message:

Date: Wed, 25 Aug 2004 10:45:09 -0400
Cc: Kernel Mailing List <linux-kernel@vger.kernel.org>
Subject: Re: Linux 2.6.9-rc1



I've run into a problem enabling CONFIG_IEEE1394_SBP2_PHYS_DMA for ppc64.  The
sbp2_handle_physdma_write() and _read() functions use bus_to_virt(), which 
doesn't appear to exist for ppc64.  Turning off the debug config parm enables 
the compile to proceed.

Chris

-

--
~Randy



