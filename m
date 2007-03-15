Date: Thu, 15 Mar 2007 12:59:32 +0100
From: Philippe De Muyter <phdm@localhost>
Subject: Re: video1394 timestamp problem
Message-ID: <20070315115932.GA16955@ingate.macqel.be>
References: <20070315101452.GA13594@ingate.macqel.be>
	<45F926BB.5030109@joow.be>
Mime-Version: 1.0
In-Reply-To: <45F926BB.5030109@joow.be>
Content-Type: text/plain; charset=us-ascii
Content-Transfer-Encoding: 8bit
Content-Disposition: inline
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Pieter Palmers <pieterp@joow.be>
Cc: linux1394-devel@lists.sourceforge.net

On Thu, Mar 15, 2007 at 11:58:03AM +0100, Pieter Palmers wrote:
> Philippe De Muyter wrote:
> > Hi all,
> > 
> > For my application I need to have precise timestamping of the video1394 frames.
> > I currently use libdc1394 `timestamp' which is just a copy of video1394
> > `filltime'.
> > 
> > I have set up a simple test installation where a very simple C program does
> > an endless loop displaying the current msec and I have pointed my iidc
> > camera to my screen.  The iidc camera is connected to the same computer.
> > I record some frames and compare the time displayed in the image and
> > the timestamp given by libdc1394/video1394.
> > 
> > I have observed time differences ranging from -150 msec to +150 msec.
> > 
> > I expected of course to have a more-or-less constant time difference, not
> > such a variable difference.
> You assume that the stuff you write to the screen is displayed 
> immediately, which is not the case. The lower bound on the screen update 
> delay is the refresh rate of the monitor, but internal console/X 
> buffering will probably introduce extra delays.

I agree with you, so the timestamp of my frame should be greater than the
time displayed in the frame.  Actually it is not always so.  The timestamp
of my frame is often BEFORE the time displayed.

Philippe



