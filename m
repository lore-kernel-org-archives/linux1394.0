Message-ID: <45F97381.2070508@s5r6.in-berlin.de>
Date: Thu, 15 Mar 2007 17:25:37 +0100
From: Stefan Richter <stefanr@s5r6.in-berlin.de>
MIME-Version: 1.0
Subject: Re: video1394 timestamp problem
References: <20070315101452.GA13594@ingate.macqel.be>
	<45F926BB.5030109@joow.be>
	<20070315115932.GA16955@ingate.macqel.be>
	<45F94A3D.7000304@s5r6.in-berlin.de>
	<20070315144712.GA22130@ingate.macqel.be>
In-Reply-To: <20070315144712.GA22130@ingate.macqel.be>
Content-Type: text/plain; charset=ISO-8859-1
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Philippe De Muyter <phdm@localhost>
Cc: linux1394-devel@lists.sourceforge.net, Pieter Palmers <pieterp@joow.be>

Philippe De Muyter wrote:
>> > The timestamp of my frame is often BEFORE the time displayed.
> I think the real question is now : when does do_gettimeofday in video1394
> run ? or Do we really get the good buffer_time for the frame ?

I have no idea how video1394 works. The discrepancy would be explained
*if* packets are received and written to the buffer _after_ buffer_time
was written to the iso context structure (and your application obtained
buffer_time from there).

If you let video1394 keep packet headers and trailers, you could take
the actual time of reception by the link layer (in terms of FireWire bus
time = cycle time). This can be converted into the corresponding local
time by means of Pieter's raw1394_read_cycle_timer() which was recently
added to SVN libraw1394, and to the kernel's raw1394 post 2.6.20.
-- 
Stefan Richter
-=====-=-=== --== -====
http://arcgraph.de/sr/



