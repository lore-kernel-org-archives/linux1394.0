Date: Tue, 20 Mar 2007 13:10:05 +0100
From: Philippe De Muyter <phdm@localhost>
Subject: Re: video1394 timestamp problem
Message-ID: <20070320121005.GA3105@ingate.macqel.be>
References: <20070315101452.GA13594@ingate.macqel.be>
	<45F926BB.5030109@joow.be>
	<20070315115932.GA16955@ingate.macqel.be>
	<45F94A3D.7000304@s5r6.in-berlin.de>
	<20070315144712.GA22130@ingate.macqel.be>
Mime-Version: 1.0
In-Reply-To: <20070315144712.GA22130@ingate.macqel.be>
Content-Type: text/plain; charset=us-ascii
Content-Transfer-Encoding: 8bit
Content-Disposition: inline
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Stefan Richter <stefanr@s5r6.in-berlin.de>
Cc: linux1394-devel@lists.sourceforge.net, Pieter Palmers <pieterp@joow.be>

On Thu, Mar 15, 2007 at 03:47:12PM +0100, Philippe De Muyter wrote:
> On Thu, Mar 15, 2007 at 02:29:33PM +0100, Stefan Richter wrote:
> > I wrote:
[...]
> 
> I think the real question is now : when does do_gettimeofday in video1394
> run ? or Do we really get the good buffer_time for the frame ?

Sorry for the false alert.  It turned out to be a nasty bug in my
application program (but someone else's code :)).

I now get a more-or-less constant delay between the time displayed and
the timestamp of the video1394 frame, about 100 msec, but I surmise this
would vary with framesize, firewire bus speed, and CPU speed.

Thanks again for the replies

Philippe



