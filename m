From: Michael Born <michael.born@stud.uni-hannover.de>
Subject: Re: Hamamatsu ORCA Firewire Camera doesn't work (coriander v0.32) - Solved?!
References: <200305221542.26957.michael.born@stud.uni-hannover.de>
In-Reply-To: <200305221542.26957.michael.born@stud.uni-hannover.de>
MIME-Version: 1.0
Message-Id: <200306050930.45023.michael.born@stud.uni-hannover.de>
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Thu Jun  5 00:31:06 2003
Content-Type: text/plain;
  charset="iso-8859-1"
Content-Transfer-Encoding: 8bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Linux 1394 development list <linux1394-devel@lists.sourceforge.net>

Sorry for the confusion.
I tried Coriander 0.32 again and got it working with the ORCA camera. I don't 
know how I got that ISO error message???
It works when I do the following steps:

start coriander
switch to "services"
method is "raw1394"
mode is "format7 x" (x changes the binning mode)
start ISO control
press "display"
press "receive"

But there is a problem with the framerate. Coriander always displays fps that 
are below the specification of the camera.
The ORCA uses framerates like 9.4, 17.5fps, ... depending on the binning mode. 
Is this non standard? In the manual is written "camera control specification 
v1.30". Where do I get this specification?

Greetings
Michael





