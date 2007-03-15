Date: Thu, 15 Mar 2007 11:14:52 +0100
From: Philippe De Muyter <phdm@localhost>
Subject: video1394 timestamp problem
Message-ID: <20070315101452.GA13594@ingate.macqel.be>
Mime-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Transfer-Encoding: 8bit
Content-Disposition: inline
List-Id: <linux1394-devel.lists.sourceforge.net>
To: linux1394-devel@lists.sourceforge.net

Hi all,

For my application I need to have precise timestamping of the video1394 frames.
I currently use libdc1394 `timestamp' which is just a copy of video1394
`filltime'.

I have set up a simple test installation where a very simple C program does
an endless loop displaying the current msec and I have pointed my iidc
camera to my screen.  The iidc camera is connected to the same computer.
I record some frames and compare the time displayed in the image and
the timestamp given by libdc1394/video1394.

I have observed time differences ranging from -150 msec to +150 msec.

I expected of course to have a more-or-less constant time difference, not
such a variable difference.

Any idea to fix that ?

Philippe



