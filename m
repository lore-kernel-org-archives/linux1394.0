From: Ben Collins <bcollins@debian.org>
Subject: Re: Prepare for the worst...API breakage coming
Message-ID: <20030208172114.GA683@phunnypharm.org>
References: <20030208074152.GC704@phunnypharm.org> <1044723976.769.25.camel@kino.dennedy.org>
Mime-Version: 1.0
In-Reply-To: <1044723976.769.25.camel@kino.dennedy.org>
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Sat Feb  8 09:23:03 2003
Content-Type: text/plain; charset=us-ascii
Content-Transfer-Encoding: 8bit
Content-Disposition: inline
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Dan Dennedy <dan@dennedy.org>
Cc: Linux1394dev <linux1394-devel@lists.sourceforge.net>

On Sat, Feb 08, 2003 at 12:06:16PM -0500, Dan Dennedy wrote:
> Does this affect linux-2.4 branch as well as trunk?

I am doing the work on linux-2.4 first and then forward porting to
trunk.


> BTW, I tried applying the PCI DMA diffs to video1394 from trunk to 2.4
> branch and video1394 oopsed on load. I did not do any further analysis.

Yeah, I just caught that. Simple typo, fixed in trunk and will be fixed
when I merge with linux-2.4 branch.

I am getting a panic in dma_region_find now. Must be some bad offset I
am passing to dma_region_offset_to_bus.

-- 
Debian     - http://www.debian.org/
Linux 1394 - http://www.linux1394.org/
Subversion - http://subversion.tigris.org/
Deqo       - http://www.deqo.com/



