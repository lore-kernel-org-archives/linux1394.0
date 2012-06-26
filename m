Date: Tue, 26 Jun 2012 21:37:44 +0200
From: Stefan Richter <stefanr@s5r6.in-berlin.de>
Subject: Re: suggestion to change 2 things in libraw1394's isochronous
	buffer handling
Message-ID: <20120626213744.2eb5f44c@stein>
In-Reply-To: <20120625114640.675db5b8@darkhorse>
References: <20120622144801.47c9866a@darkhorse> <20120622140723.5e7d18db@stein>
	<4FE46451.4000708@ladisch.de> <20120622165226.3ac8793b@darkhorse>
	<4FE46EFD.7010408@ladisch.de> <20120622171506.5129f9fc@stein>
	<20120624011754.20b5c7e2@stein> <4FE7050E.5020306@ladisch.de>
	<20120625114640.675db5b8@darkhorse>
Mime-Version: 1.0
Content-Type: text/plain; charset=US-ASCII
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Igor Kuzmin <parafin@ximea.com>
Cc: linux1394-devel@lists.sourceforge.net

On Jun 25 Igor Kuzmin wrote:
> On Sun, 24 Jun 2012 14:16:14 +0200
> Clemens Ladisch <clemens@ladisch.de> wrote:
> 
> > I wrote:
> > >Stefan Richter wrote:
> > >> On Jun 22 Igor Kuzmin wrote:
> > >>> first one enables write access to receive buffer,
> > >>
> > >> This is certainly useful; the libdc1394 folks did such a change to their
> > >> library a while ago.  It triggers an obscure kernel bug though which was
> > >> fixed only recently in kernel 3.5-rc1:
> > >>
> > >> The kernel bug only matters if the hardware platform
> > >>   - has got an IOMMU or with "software IOMMU" (DMA bounce buffers)
> > >> /and/
> > >>   - cares not only about the synchronization direction during ongoing DMA
> > >>     but also at the time when the IOMMU mapping or bounce buffer is being
> > >>     created.
> > >
> > > Or if the architecture does not have DMA-coherent caches (nowadays, the
> > > only common one is ARM).  When the contents of memory and cache differ,
> > > using the wrong DMA direction will retain the wrong data.

The DMA direction was actually correct at the time when the first and all
subsequent packets were to be synced.  It was only incorrectly set during
allocation of the DMA mapping; the precise effects of this mismatch would
obviously be heavily implementation dependent.

> > ... and without the bug, write accesses to the receive buffer are
> > unreliable:  If parts of two packets share one cache line (which is more
> > likely after removing the alignment), and the application writes to the
> > first packet, and the second packet is written by the controller to main
> > memory and then synchronized by dropping that cache line, the written
> > value will silently vanish.
> > 
> > Igor, you probably don't care about ARM, but why do you need to write
> > to the receive buffer?
> 
> To avoid unnecessary copying/reduce memory footprint. We need to do
> some transformations of the data send by device and our existing code
> assumes that it can be done in-place.

I should have noted the use case as well as the caveats of a writable IR
buffer in the respective commit log...  I will mention it in the release
notes then.
-- 
Stefan Richter
-=====-===-- -==- ==-=-
http://arcgraph.de/sr/



