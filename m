Subject: Re: Iso Bandwidth Management and Exterally Triggered Cameras
From: Dan Dennedy <dan@dennedy.org>
In-Reply-To: <3FAD22F8.9080102@wldelft.nl>
References: <3FAD22F8.9080102@wldelft.nl>
Message-Id: <1068353224.18076.101.camel@kino.dennedy.org>
Mime-Version: 1.0
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Sat Nov  8 20:48:06 2003
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Irv Elshoff <Irv.Elshoff@wldelft.nl>
Cc: Linux1394-Devel <linux1394-devel@lists.sourceforge.net>

On Sat, 2003-11-08 at 12:08, Irv Elshoff wrote:
> Greetings,
> 
> I have a question about Linux1394 and multiple externally triggered 
> digital video cameras.  I have 4-7 Sony DFW-X700s connected to a single 
> Linux PC through a single FireWire host controller (interface card) that 
> supports 8 isochronous receive contexts.   The cameras are synchronized 
> by means of an external trigger that fires at one frame per second.  
> Theoretically there is enough bandwidth for 20 cameras (on a 400 Mb/s 
> bus).  Unfortunately, I can only get three going simultaneously.

Wow, 20 cameras at once.

> Bandwidth allocation is done by the IRM on the OHCI chip. 

IRM is the designated node for accessing the bandwidth allocation
register address.

> The kernel 
> drivers request (and release) bandwidth by interacting with the IRM.

AFAIK, the Linux1394 drivers, libraw1394, and libdc1394 are NOT
allocating any bandwidth.

> The drivers and libraries (libdc1394) translate pixels times frames per 
> second to 1394 bandwidth allocation units.  Since they don't have any 
> way of knowing my trigger frequency, they assume the frame rate I 
> specified in the setup call (along with format, mode, etc.).  My problem 
> is that I never actually use this frame rate because I put the cameras 
> into trigger mode before starting iso transmission.  The IRM gets a 
> greater bandwidth claim from the kernel than strictly required, and this 
> adversely limits the number of camera I can use simultaneously.

How are you observing this?

The transmitter is the end point responsible for allocating bandwidth,
not the receiving program (libdc1394). I think your cameras are
allocating bandwidth with the IRM.





