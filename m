From: Michael Born <michael.born@stud.uni-hannover.de>
Subject: DC programming questions
MIME-Version: 1.0
Message-Id: <200306050911.20284.michael.born@stud.uni-hannover.de>
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Thu Jun  5 00:15:07 2003
Content-Type: text/plain;
  charset="us-ascii"
Content-Transfer-Encoding: 8bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: linux1394-devel@lists.sourceforge.net

Hallo Firewire masters.

I try to start programming my FW digital cameras (Sony VL500 and Hamamatsu 
ORCA C4742-95). I read the FAQ and the Technical overview at 
www.linux1394.org .
In the FAQ it is written that one have to use libdc1394 for this task and that 
an improved lib is being developed. What is the status of this development 
and what will be the major improvements of this new lib?

The link to the "Instrumentation and Industrial Control Digital Camera (IIDC) 
Specification ver. 1.30" at the website leads me to a 4 line comment with no 
information.

I got pictures out of the ORCA with a slightly modified "grab_partial_image" 
from the libdc1394/examples.
The ORCA seems only to accept fixed locations/widths/hights of the "partial" 
image.

Why are the framerates fixed to some values (7.5, 15, 30fps)? The ORCA 
supports (depending on the binning mode) format7 modes with 9.4, 17.5, 30.7 
and 49.2Hz. The framerates also differ when using partial images of different 
size (seen with the original Windows software).

Sorry for that bunch of questions.
I hope you can help.

Greetings
Michael



