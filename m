Subject: Re: video1394 timestamp problem
From: David Moore <dcm@MIT.EDU>
In-Reply-To: <45F97381.2070508@s5r6.in-berlin.de>
References: <20070315101452.GA13594@ingate.macqel.be>
	<45F926BB.5030109@joow.be> <20070315115932.GA16955@ingate.macqel.be>
	<45F94A3D.7000304@s5r6.in-berlin.de>
	<20070315144712.GA22130@ingate.macqel.be>
	<45F97381.2070508@s5r6.in-berlin.de>
Date: Thu, 15 Mar 2007 12:48:19 -0400
Message-Id: <1173977299.15642.6.camel@aries.csail.mit.edu>
Mime-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Stefan Richter <stefanr@s5r6.in-berlin.de>
Cc: linux1394-devel@lists.sourceforge.net, Philippe De Muyter <phdm@localhost>, Pieter Palmers <pieterp@joow.be>

On Thu, 2007-03-15 at 17:25 +0100, Stefan Richter wrote:
> I have no idea how video1394 works. The discrepancy would be explained
> *if* packets are received and written to the buffer _after_ buffer_time
> was written to the iso context structure (and your application obtained
> buffer_time from there).
> 

In video1394, the buffer time is written during the interrupt handler
for the last ISO packet of a video frame (with a call to
do_gettimeofday).

Of course, there's always a possibility that there is a bug somewhere in
video1394's handling of this timestamp.

> If you let video1394 keep packet headers and trailers, you could take
> the actual time of reception by the link layer (in terms of FireWire bus
> time = cycle time). This can be converted into the corresponding local
> time by means of Pieter's raw1394_read_cycle_timer() which was recently
> added to SVN libraw1394, and to the kernel's raw1394 post 2.6.20.

Yes, that would be the ideal way to do it.  At the moment video1394
discards the cycle time, so it would not be possible without a redesign
of video1394.  However, this will be possible with Juju.

(Incidentally, the Mac OS port of libdc1394 uses this strategy, so at
the moment, its timestamps are probably more accurate than Linux's).

Some cameras also provide a vendor-specific feature of embedding the
1394 cycle time in the image data itself.  I know Point Grey cameras
have this feature.

-David




