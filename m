Message-ID: <3FAD22F8.9080102@wldelft.nl>
From: Irv Elshoff <Irv.Elshoff@wldelft.nl>
MIME-Version: 1.0
Subject: Iso Bandwidth Management and Exterally Triggered Cameras
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Sat Nov  8 09:08:03 2003
Content-Type: text/plain; charset=ISO-8859-1; format=flowed
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: linux1394-devel@lists.sourceforge.net

Greetings,

I have a question about Linux1394 and multiple externally triggered 
digital video cameras.  I have 4-7 Sony DFW-X700s connected to a single 
Linux PC through a single FireWire host controller (interface card) that 
supports 8 isochronous receive contexts.   The cameras are synchronized 
by means of an external trigger that fires at one frame per second.  
Theoretically there is enough bandwidth for 20 cameras (on a 400 Mb/s 
bus).  Unfortunately, I can only get three going simultaneously.

Bandwidth allocation is done by the IRM on the OHCI chip.  The kernel 
drivers request (and release) bandwidth by interacting with the IRM.  
The drivers and libraries (libdc1394) translate pixels times frames per 
second to 1394 bandwidth allocation units.  Since they don't have any 
way of knowing my trigger frequency, they assume the frame rate I 
specified in the setup call (along with format, mode, etc.).  My problem 
is that I never actually use this frame rate because I put the cameras 
into trigger mode before starting iso transmission.  The IRM gets a 
greater bandwidth claim from the kernel than strictly required, and this 
adversely limits the number of camera I can use simultaneously.

I'm not a kernel hacker or 1394 library developer (yet?), so I can't 
offer a ready solution (aka patch).  But I'd like to suggest a new 
function to libdc1394 to set an external trigger rate.  It would be 
invoked between dc1394_dma_setup_capture and 
dc1394_start_iso_transmission and would adjust something somewhere so 
that the IRM will ultimately get a made-to-measure bandwidth request.  
I'm willing to implement and test this myself, but I definitely need 
some help getting started from those in the know.

Cheers,
    Irv Elshoff.






