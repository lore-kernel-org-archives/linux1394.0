From: Arne Caspari <arnem@informatik.uni-bremen.de>
Subject: Re: raw1394 bandwidth allocation
Message-ID: <20040204085816.GA15956@localhost>
Reply-To: linux1394 devel <linux1394-devel@lists.sourceforge.net>
References: <20040201140737.5b9ec345.hvilleneuve@cvds.com> <200402022148.i12Lminl008108@einhorn.in-berlin.de> <20040203083815.GA29630@localhost> <40200604.7090601@ict.tuwien.ac.at>
Mime-Version: 1.0
In-Reply-To: <40200604.7090601@ict.tuwien.ac.at>
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Wed Feb  4 00:59:16 2004
Content-Type: text/plain; charset=us-ascii
Content-Transfer-Encoding: 8bit
Content-Disposition: inline
List-Id: <linux1394-devel.lists.sourceforge.net>
To: linux1394 devel <linux1394-devel@lists.sourceforge.net>

Reply to the mail from Manfred Weihs (weihs@ict.tuwien.ac.at):

> >  1) the driver handles bus resets with an interrupt handler. Therefore it 
> >  is able to reclaim resources within 1 sec. This works regardless of 
> >     how well written the application is. Whoever uses my driver - it is 
> >     guaranteed that he never screws up the 1394 bus!
> 
> The problem is, that maybe another device is now responsible for 
> allocating the resources.
> 

This may be true for IEC 61883 devices. I do not know this protocol to well. 
If the protocol defines ways to determine which device is responsible to allocate 
and free resources, it is clear that in this case this ways have to be followed. 

But I am talking about devices without such protocols. DCAM leaves resource management 
to the controlling host, as does our custom device, as will our future custom devices do 
and as many other custom devices do.

My problem is: With raw1394 leaving resource management to the host is only possible if 
the application developer is aware of this ( and even if the application developer handles 
resource management, it still has caveats ). 

But I do not even want the application developer to worry whether his device is on the 1394 bus 
or on the USB bus or on the PCI bus or whatever. The developer should not care about resource 
management.



> >  2) The driver recognizes if the application using this driver is gone. 
> >  It is then able to shut down the device properly and free the 
> >     resources allocated for the device. 
> 
> The problem is, that maybe another device is responsible to free the 
> resources or that the resources should not be freed yet, because there 
> are still other listeners...

Again, this is only true for specific protocols. 

> >  2) With the current software, it is impossible to handle badly written 
> >  apps. If an application crashes or otherwise fails to handle 
> >     resources correctly, it renders the 1394 bus unusable for other 
> >     application or devices. BAD!
> 
> The only way to fix this would be to force a bus reset, when the 
> application crashes. Then the resources would be free, and if they are 
> still needed by other devices, they would have to re-allocate them.

Issuing a bus reset is only a bad hack to solve this. On Windows, everything 
is handled correctly without bus resets.

> 
> Furthermore, if the application crashes, the isochronous source will -- 
> as you already pointed out -- continue streaming. Therefore the 
> resources should not be freed, because they are still in use.
> They only should be only released, when the source stops streaming 
> (either on  command or because of a bus reset).

Sure enough streaming devices without allocated resources are bad. On the other hand: 
All DCAM devices and apparently devices not using IEC 61883 stream their data without 
having resources allocated if you are using Linux currently. So nothing becomes 
worse.

> 
> I do not think, that such daemon would bring much benefit. It can crash 
> in the same way as other applications can.
> But feel free to design you applications as a client and a server 
> process, which communicate somehow (via pipes or sockets or whatever).

The daemon will be developed, tested and after a while will certainly run stable ( or stable 
enough ) and will ever continue to do so. 

But applications will be developed again and again, they will crash often during development time 
and then frustrate the developers because the resource management sucks and can not cope with crashes. 


I am developing drivers for firewire devices on Windows for over 2 Years now and I privately use 
Linux exclusively for ..dunno 8 years or so now. I will totaly agree that firewire support on Windows 
is not the best thing ever - buggy as it is and not very well documented. But in comparsion to Windows, 
I now think that firewire support on Linux sucks. Sorry if someone feels offended - I really think that 
Linux 1394 support works very well for many custom ( embedded applications or whatever ) systems. 

But currently I am designing something which should be usable in a convenient way to Jon Doe. We 
(speaking of the company I work for ( www.theimagingsource.com ) ) are somewhat successfull with our 
Imaging Toolkit for Windows. But doing similar on Linux is obviously not possible on Linux with the 
current infrastructure - it is way behind Windows. 


I promise to do my best to work on the Linux infrastructure though ( and let all the code become 
open sourced ). 

 -Arne



