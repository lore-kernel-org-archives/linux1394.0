From: Arne Caspari <arnem@informatik.uni-bremen.de>
Subject: Re: raw1394 bandwidth allocation
Message-ID: <20040203083815.GA29630@localhost>
Reply-To: linux1394 devel <linux1394-devel@lists.sourceforge.net>
References: <20040201140737.5b9ec345.hvilleneuve@cvds.com> <200402022148.i12Lminl008108@einhorn.in-berlin.de>
Mime-Version: 1.0
In-Reply-To: <200402022148.i12Lminl008108@einhorn.in-berlin.de>
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Tue Feb  3 00:39:05 2004
Content-Type: text/plain; charset=us-ascii
Content-Transfer-Encoding: 8bit
Content-Disposition: inline
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Stefan Richter <stefanr@s5r6.in-berlin.de>
Cc: linux1394 devel <linux1394-devel@lists.sourceforge.net>

Reply to the mail from Stefan Richter (stefanr@s5r6.in-berlin.de):

> On  1 Feb, Hugo Villeneuve wrote:
> > I think that bandwidth and isochronous channels allocation should
> > go in the kernel. I work with FireWire audio devices, and sometimes
> > the streaming application would crash or hangs. Then, when I want
> > to restart it, I need to power off and then on the device, or
> > generate a bus reset to free the resources in order to be able to
> > stream audio again on that device. In fact, I ended up putting a
> > "bus reset" button on the gui as a very ugly "hack" to free the
> > resources.
> 
> So we have the two requested features for raw1394:
> a) unattended reallocation of iso resources within 1000ms after
>    a bus reset;
> b) unattended deallocation of iso resources, associated with an
>    fd, as soon as the fd is closed.
> Resources mean channels and bandwith here.

a) is a requirement of the ieee 1394 protocol. Suggestions to leave bus reset 
handling and reallocation of resources after bus reset to the application would 
mean that an application can not be guaranteed to be conformant to ieee1394. 
Even if this really is not causing problems in real live, this is really bad.

My applications will be compared to their Windows(TM) pendands. Bandwidth management 
works perfectly on Windows(TM) machines - I know that, I wrote and tested the drivers 
for our firewire devices. On Windows, this works because 

  1) the driver handles bus resets with an interrupt handler. Therefore it is able to 
     reclaim resources within 1 sec. This works regardless of how well written the application 
     is. Whoever uses my driver - it is guaranteed that he never screws up the 1394 bus!
     
  2) The driver recognizes if the application using this driver is gone. It is then able to 
     shut down the device properly and free the resources allocated for the device. 


If you compare this to an application running on Linux using libraw1394 you notice the missing 
functionality: 

  1) There can be situations where the application is not able to reclaim resources in time. It could be 
     swapped out, it could be suspended or it could be badly written ( ie. not calling raw1394_loop_iterate in time ).
     This leads to the situation where other devices / applications may claim resources belonging to the application. 
     As a consequence the 1394 can be screwed up and there is no way for the application to avoid it. BAD!

  2) With the current software, it is impossible to handle badly written apps. If an application crashes or otherwise 
     fails to handle resources correctly, it renders the 1394 bus unusable for other application or devices. BAD!


Even the changes to raw1394 solve only part of the problem. These are the problems which remain: 

  a) Since raw1394 would not know the device the resources were allocated for, it would reclaim the resources even 
     if the device was unplugged.

  b) If the application crashes, the device which was controlled by the application is still streaming data. As raw1394 
     will free resources for this device, the device is streaming without resources allocated. 


I really want to solve these issues. From my experience with Windows systems, I know that many people accidently try 
to exceed bandwidth on the bus when they are using more than one camera. Also channels need to be correctly allocated 
even if multiple applications are used. 

So these are the solutions I see: 

 I) Do the same thing windows does: Write a kernel mode driver for each device ( or device class ). I would consider this 
    a bad thing to do.

 II) Implement full resource management capabilities. I am thinking of a user space daemon where applications register and 
     unregister devices and their bandwidth/channel needs. Also apps should be able to register an un-initialize policy for 
     devices. 

What do you think about such a user space daemon?

 -Arne



> 



