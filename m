From: Bill Fink <billfink@mindspring.com>
Subject: Re: Prepare for the worst...API breakage coming
Message-Id: <20030209133506.5cef5bba.billfink@mindspring.com>
In-Reply-To: <20030209132118.A2765@morpheus>
References: <20030208074152.GC704@phunnypharm.org>
	<1044723976.769.25.camel@kino.dennedy.org>
	<20030208193638.A26189@morpheus>
	<20030208210406.6d565957.billfink@mindspring.com>
	<20030208212357.A28478@morpheus>
	<20030208215604.1394d41c.billfink@mindspring.com>
	<20030208222117.A29649@morpheus>
	<20030209122042.31521f04.billfink@mindspring.com>
	<20030209131322.01ebb3d7.billfink@mindspring.com>
	<20030209132118.A2765@morpheus>
Mime-Version: 1.0
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Sun Feb  9 10:36:02 2003
Content-Type: text/plain; charset=US-ASCII
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Dan Maas <dmaas@maasdigital.com>
Cc: dan@dennedy.org, bcollins@debian.org, linux1394-devel@lists.sourceforge.net

Hi Dan,

On Sun, 9 Feb 2003, Dan Maas wrote:

> > I did a quick test to measure the additional overhead.  With:
> > 
> > 	xine -p /dev/ieee1394/dv/host0/NTSC/in#demux:rawdv
> > 
> > Out of 1000 video frames, it skipped 39.4% due to lack of CPU.  With:
> > 
> > 	cat /dev/ieee1394/dv/host0/NTSC/in | xine -p stdin://#demux:rawdv
> > 
> > It skipped 40.9%.  This was on my dual 500 MHz G4 (but only using one
> > CPU).  So the actual additional overhead doesn't appear to be particularly
> > significant, which surprised me but was pleasant to discover.
> 
> The DV data stream is only 3.6MB/sec, which should be easy for any
> modern CPU/memory system to handle. I am inclined to believe that the
> dropped frames are due to inefficiency of the DV decoder or the GUI
> playback system. (when I handle DV with my command-line tools, I
> expect *zero* dropped frames - even a single dropped frame in
> unacceptable for my work :). If xine eventually switches to libiec61883
> things should improve a bit too.

If I were to switch to SMP, I would get much better since xine is
multi-threaded.  As it is, the 40% skipping gives about 18 fps, which
is an order of magnitude better than the one or maybe two frames per
second I was getting with playdv.  Hopefully xine will eventually
take advantage of libiec61883 to squeeze even more performance out
of the available CPU.

						-Bill



