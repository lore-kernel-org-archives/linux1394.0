From: Ben Collins <bcollins@debian.org>
Subject: (complete) Re: Video1394 Conversion to PCI DMA
Message-ID: <20030202175147.GS18286@phunnypharm.org>
References: <20030201055648.GO18286@phunnypharm.org>
Mime-Version: 1.0
In-Reply-To: <20030201055648.GO18286@phunnypharm.org>
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Sun Feb  2 09:55:40 2003
Content-Type: text/plain; charset=us-ascii
Content-Transfer-Encoding: 8bit
Content-Disposition: inline
List-Id: <linux1394-devel.lists.sourceforge.net>
To: linux1394-devel@lists.sourceforge.net

On Sat, Feb 01, 2003 at 12:56:48AM -0500, Ben Collins wrote:
> Now that I have one of these cameras I am converting it to use the more
> portable DMA routines. I've converted the region routines in r761 of the
> svn repo. I need someone to test this since I cannot fully test until I
> convert other portions over to PCI DMA aswell.
> 
> Need 2.5.59 to test this though.

I've finished the conversion. Many indirect thanks to Dan Maas for
giving us the dma.[ch] routines. Made the job really straight forward.

Now the problem is we are kind of screwed still on architectures where
the userspace is not native bitness. E.g. sparc64 where 99% of userspace
is 32bit.

Why are we screwed? Because video1394, raw1394 and dv1394 are using
base 0 ioctl cmd numbers and not standard allocated major based ioctl's.
This means we cannot supply compat functions (2.5.x allows us to
register 32bit handlers for our ioctl's on 64bit architectures) because
0, 1, 2, etc, are not unique command numbers.

We may end up breaking API to fix this.

Can I get some folks with i386 using video1394 with > 896megs of ram to
test out the new driver in SVN? You have to use 2.5.59 to do it. We've
pretty much lost 2.4.x compatibility in trunk now and I don't plan on
working on getting it fixed (I'd be willing to take sane patches,
maybe).

-- 
Debian     - http://www.debian.org/
Linux 1394 - http://www.linux1394.org/
Subversion - http://subversion.tigris.org/
Deqo       - http://www.deqo.com/



