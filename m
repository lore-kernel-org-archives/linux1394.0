From: Bill Fink <billfink@mindspring.com>
Subject: Re: Prepare for the worst...API breakage coming
Message-Id: <20030209131322.01ebb3d7.billfink@mindspring.com>
In-Reply-To: <20030209122042.31521f04.billfink@mindspring.com>
References: <20030208074152.GC704@phunnypharm.org>
	<1044723976.769.25.camel@kino.dennedy.org>
	<20030208193638.A26189@morpheus>
	<20030208210406.6d565957.billfink@mindspring.com>
	<20030208212357.A28478@morpheus>
	<20030208215604.1394d41c.billfink@mindspring.com>
	<20030208222117.A29649@morpheus>
	<20030209122042.31521f04.billfink@mindspring.com>
Mime-Version: 1.0
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Sun Feb  9 10:14:03 2003
Content-Type: text/plain; charset=US-ASCII
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Bill Fink <billfink@mindspring.com>
Cc: dmaas@maasdigital.com, dan@dennedy.org, bcollins@debian.org, linux1394-devel@lists.sourceforge.net

A quick followup:

On Sun, 9 Feb 2003, I wrote:

> On Sat, 8 Feb 2003, Dan Maas wrote:
> 
> > * Bill Fink (billfink@mindspring.com) wrote:
> > > > Eventually xine should switch to the new generic isochronous API,
> > > > which will reduce the latency and CPU usage and lessen the chance of
> > > > dropping frames.
> > > 
> > > Hmmm.  I can see the advantages of that.  However, right now xine
> > > just uses a generic file input plugin for this.  This would mean
> > > xine (and any other multimedia players) would need to add a special
> > > input plugin for handling live rawdv streams, which adds some
> > > complexity.
> > 
> > Yes. My plan is to give application developers two options: one will
> > be to link with a library (libiec61883) that provides the DV-over-1394
> > protocol handling. This will be the highest-performance option, but it
> > will require a custom input plugin. However, libiec61883 will also
> > include simple programs that emulate the read/write interface of
> > dv1394. 'dvin' will capture DV from the 1394 bus and write it to
> > stdout, and 'dvout' will do the same thing for playback.
> > 
> > So, assuming xine can accept input from stdin (or a named pipe) you
> > will be able to accomplish what you've been doing like this:
> > 
> > dvin | xine -
> > 
> > (assuming xine follows the convention that '-' means "read from stdin",
> > otherwise you'll have to do a little trick with a named pipe)
> 
> That sounds reasonable.  I just tried the following little experiment:
> 
> 	cat /dev/ieee1394/dv/host0/NTSC/in | xine -p stdin://#demux:rawdv
> 
> There were some glitches at the beginning, probably due to the buffering
> through the pipe, but after about 15 seconds it seemed to stabilize and
> give decent video playout.  There is of course some additional overhead
> with doing this via a pipe and the extra copying of the rawdv video
> stream data.

I did a quick test to measure the additional overhead.  With:

	xine -p /dev/ieee1394/dv/host0/NTSC/in#demux:rawdv

Out of 1000 video frames, it skipped 39.4% due to lack of CPU.  With:

	cat /dev/ieee1394/dv/host0/NTSC/in | xine -p stdin://#demux:rawdv

It skipped 40.9%.  This was on my dual 500 MHz G4 (but only using one
CPU).  So the actual additional overhead doesn't appear to be particularly
significant, which surprised me but was pleasant to discover.

						-Bill



