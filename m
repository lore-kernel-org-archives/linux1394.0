From: Ben Collins <bcollins@debian.org>
Subject: Re: libraw1394 release coming
Message-ID: <20030717171528.GH1171@phunnypharm.org>
References: <10944.1058164317@www48.gmx.net> <20030714133254.GJ450@phunnypharm.org> <20030714172021.A23163@morpheus>
Mime-Version: 1.0
In-Reply-To: <20030714172021.A23163@morpheus>
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Thu Jul 17 10:19:19 2003
Content-Type: text/plain; charset=us-ascii
Content-Transfer-Encoding: 8bit
Content-Disposition: inline
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Dan Maas <dmaas@maasdigital.com>
Cc: a.neundorf-work@gmx.net, linux1394-devel@lists.sourceforge.net

On Mon, Jul 14, 2003 at 05:20:21PM -0400, Dan Maas wrote:
> Alex's RECV_FLUSH patch still needs to go into libraw1394 also. The
> addition of raw1304_iso_recv_flush() is fine. Please do not commit the
> other parts dealing with dma_mode, since I am still working on that
> code.

Dan, can you take care of the RECV_FLUSH patch? You have access to both
the ieee1394 and libraw1394 repo's.

As soon as all the little tidbits get synced, I'll do a 0.10.1 release.

-- 
Debian     - http://www.debian.org/
Linux 1394 - http://www.linux1394.org/
Subversion - http://subversion.tigris.org/



