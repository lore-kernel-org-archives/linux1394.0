From: Michael Born <michael.born@stud.uni-hannover.de>
Subject: Re: Hamamatsu ORCA Firewire Camera doesn't work (coriander v0.32)
References: <200305221542.26957.michael.born@stud.uni-hannover.de> <1053701134.2157.47.camel@ha008>
In-Reply-To: <1053701134.2157.47.camel@ha008>
MIME-Version: 1.0
Message-Id: <200305261112.07029.michael.born@stud.uni-hannover.de>
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Mon May 26 02:25:01 2003
Content-Type: text/plain;
  charset="iso-8859-15"
Content-Transfer-Encoding: 8bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Linux 1394 development list <linux1394-devel@lists.sourceforge.net>

Thanks for your responses.

I will try out the example programs and report what happened.

Here are some further information about the camera.

http://www.hamamatsu.de/kameras/orca_1394/orca1394l.pdf

I've got a manual that hase some more data:
- camera operates Format 7 modes: Mode 0 (normal), Mode 1 (2x2 binning), Mode 
2 (4x4 binning) and Mode 3 (8x8 binning)
- camera supports partial scanning (sub array scan): only that subarray will 
be readout - framerate increases

this works with the (dongled) Windows software from Hamammatsu (Hi-Pic).

Best regards
Michael

PS: I should retest coriander concerning the error messages. There were 2 
Start ISO buttons in different places. The first one generated the "ISO not 
properly restarted" message, while the second reported nothing ...





