From: Jody McIntyre <scjody@modernduck.com>
Subject: CONFIG_IEEE1394_SBP2_PHYS_DMA in sbp2.c
Message-ID: <20050413230113.GE1111@conscoop.ottawa.on.ca>
Mime-Version: 1.0
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Wed Apr 13 16:02:31 2005
Content-Type: text/plain; charset=us-ascii
Content-Transfer-Encoding: 8bit
Content-Disposition: inline
List-Id: <linux1394-devel.lists.sourceforge.net>
To: linux1394-devel@lists.sourceforge.net

Does anyone know the purpose of CONFIG_IEEE1394_SBP2_PHYS_DMA in sbp2.c?
It won't work on certain platforms (e.g. ppc64) so it needs to be fixed
or removed.  What's it needed for?  sbp2 on pcilynx?  Anything else?

I'm also a little concerned that we use OHCI's physical DMA in the first
place.  Does anyone know the history or rationale behind this?

Thanks,
Jody



