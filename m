From: Ben Collins <bcollins@debian.org>
Subject: Re: (complete) Re: Video1394 Conversion to PCI DMA
Message-ID: <20030204044833.GA496@phunnypharm.org>
References: <1044313029.2891.76.camel@kino.dennedy.org>
Mime-Version: 1.0
In-Reply-To: <1044313029.2891.76.camel@kino.dennedy.org>
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Mon Feb  3 20:50:02 2003
Content-Type: text/plain; charset=us-ascii
Content-Transfer-Encoding: 8bit
Content-Disposition: inline
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Dan Dennedy <dan@dennedy.org>
Cc: Linux1394dev <linux1394-devel@lists.sourceforge.net>, libdc1394-devel <libdc1394-devel@lists.sourceforge.net>

On Mon, Feb 03, 2003 at 06:33:18PM -0500, Dan Dennedy wrote:
> The diffs should apply to linux-2.4 branch since I have added the dma
> functions to it for dv1394.
> 
> For those who need to test this on >1GB and are stuck on kernel 2.4,
> first get the linux-2.4 branch from subversion and then patch with the
> follow diffs:
> http://www.linux1394.org/viewcvs/trunk/video1394.c?r1=680&r2=761&root=Linux+IEEE-1394
> http://www.linux1394.org/viewcvs/trunk/video1394.c?r1=761&r2=765&root=Linux+IEEE-1394
> 
> I will test on a lesser machine for now.

Good idea. I was wanting to backport the diffs once they were tested
anyway.

Thanks!

-- 
Debian     - http://www.debian.org/
Linux 1394 - http://www.linux1394.org/
Subversion - http://subversion.tigris.org/
Deqo       - http://www.deqo.com/



