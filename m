Subject: Re: (complete) Re: Video1394 Conversion to PCI DMA
From: Dan Dennedy <dan@dennedy.org>
Message-Id: <1044313029.2891.76.camel@kino.dennedy.org>
Mime-Version: 1.0
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Mon Feb  3 15:46:01 2003
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Linux1394dev <linux1394-devel@lists.sourceforge.net>
Cc: libdc1394-devel <libdc1394-devel@lists.sourceforge.net>

The diffs should apply to linux-2.4 branch since I have added the dma
functions to it for dv1394.

For those who need to test this on >1GB and are stuck on kernel 2.4,
first get the linux-2.4 branch from subversion and then patch with the
follow diffs:
http://www.linux1394.org/viewcvs/trunk/video1394.c?r1=680&r2=761&root=Linux+IEEE-1394
http://www.linux1394.org/viewcvs/trunk/video1394.c?r1=761&r2=765&root=Linux+IEEE-1394

I will test on a lesser machine for now.

On Sun, 2003-02-02 at 12:51, Ben Collins wrote:
> On Sat, Feb 01, 2003 at 12:56:48AM -0500, Ben Collins wrote:
> > Now that I have one of these cameras I am converting it to use the more
> > portable DMA routines. I've converted the region routines in r761 of the
> > svn repo. I need someone to test this since I cannot fully test until I
> > convert other portions over to PCI DMA aswell.
> > 
> > Need 2.5.59 to test this though.
> 
> I've finished the conversion. Many indirect thanks to Dan Maas for
> giving us the dma.[ch] routines. Made the job really straight forward.
> 
> Now the problem is we are kind of screwed still on architectures where
> the userspace is not native bitness. E.g. sparc64 where 99% of userspace
> is 32bit.
> 
> Why are we screwed? Because video1394, raw1394 and dv1394 are using
> base 0 ioctl cmd numbers and not standard allocated major based ioctl's.
> This means we cannot supply compat functions (2.5.x allows us to
> register 32bit handlers for our ioctl's on 64bit architectures) because
> 0, 1, 2, etc, are not unique command numbers.
> 
> We may end up breaking API to fix this.
> 
> Can I get some folks with i386 using video1394 with > 896megs of ram to
> test out the new driver in SVN? You have to use 2.5.59 to do it. We've
> pretty much lost 2.4.x compatibility in trunk now and I don't plan on
> working on getting it fixed (I'd be willing to take sane patches,
> maybe).




