Message-ID: <45F926BB.5030109@joow.be>
Date: Thu, 15 Mar 2007 11:58:03 +0100
From: Pieter Palmers <pieterp@joow.be>
MIME-Version: 1.0
Subject: Re: video1394 timestamp problem
References: <20070315101452.GA13594@ingate.macqel.be>
In-Reply-To: <20070315101452.GA13594@ingate.macqel.be>
Content-Type: text/plain; charset=ISO-8859-1; format=flowed
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Philippe De Muyter <phdm@localhost>
Cc: linux1394-devel@lists.sourceforge.net

Philippe De Muyter wrote:
> Hi all,
> 
> For my application I need to have precise timestamping of the video1394 frames.
> I currently use libdc1394 `timestamp' which is just a copy of video1394
> `filltime'.
> 
> I have set up a simple test installation where a very simple C program does
> an endless loop displaying the current msec and I have pointed my iidc
> camera to my screen.  The iidc camera is connected to the same computer.
> I record some frames and compare the time displayed in the image and
> the timestamp given by libdc1394/video1394.
> 
> I have observed time differences ranging from -150 msec to +150 msec.
> 
> I expected of course to have a more-or-less constant time difference, not
> such a variable difference.
You assume that the stuff you write to the screen is displayed 
immediately, which is not the case. The lower bound on the screen update 
delay is the refresh rate of the monitor, but internal console/X 
buffering will probably introduce extra delays.

I think the only way to avoid this is to program your timer display 
routine as if it were a game (i.e. in OpenGL). But even then I wouldn't 
be surprised if there were periodic latency spikes. After all, a human 
doesn't notice these if they are not too numerous.

I think you need to rethink your test setup, but I don't have an 
alternative.

Greets,

Pieter

> 
> Any idea to fix that ?
> 
> Philippe
> 
> -------------------------------------------------------------------------
> Take Surveys. Earn Cash. Influence the Future of IT
> Join SourceForge.net's Techsay panel and you'll get the chance to share your
> opinions on IT & business topics through brief surveys-and earn cash
> http://www.techsay.com/default.php?page=join.php&p=sourceforge&CID=DEVDEV
> _______________________________________________
> mailing list linux1394-devel@lists.sourceforge.net
> https://lists.sourceforge.net/lists/listinfo/linux1394-devel
> 




