From: Dan Maas <dmaas@maasdigital.com>
Subject: Re: libraw1394 release coming
Message-ID: <20030714172021.A23163@morpheus>
References: <10944.1058164317@www48.gmx.net> <20030714133254.GJ450@phunnypharm.org>
Mime-Version: 1.0
In-Reply-To: <20030714133254.GJ450@phunnypharm.org>; from bcollins@debian.org on Mon, Jul 14, 2003 at 09:32:54AM -0400
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Mon Jul 14 14:22:02 2003
Content-Type: text/plain; charset=us-ascii
Content-Transfer-Encoding: 8bit
Content-Disposition: inline
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Ben Collins <bcollins@debian.org>
Cc: a.neundorf-work@gmx.net, linux1394-devel@lists.sourceforge.net

Alex's RECV_FLUSH patch still needs to go into libraw1394 also. The
addition of raw1304_iso_recv_flush() is fine. Please do not commit the
other parts dealing with dma_mode, since I am still working on that
code.

Regards,
Dan



