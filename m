Message-ID: <40200604.7090601@ict.tuwien.ac.at>
From: Manfred Weihs <weihs@ict.tuwien.ac.at>
MIME-Version: 1.0
Subject: Re: raw1394 bandwidth allocation
References: <20040201140737.5b9ec345.hvilleneuve@cvds.com> <200402022148.i12Lminl008108@einhorn.in-berlin.de> <20040203083815.GA29630@localhost>
In-Reply-To: <20040203083815.GA29630@localhost>
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Tue Feb  3 13:16:02 2004
Content-Type: text/plain; charset=us-ascii; format=flowed
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: linux1394 devel <linux1394-devel@lists.sourceforge.net>

Arne Caspari wrote:
>>So we have the two requested features for raw1394:
>>a) unattended reallocation of iso resources within 1000ms after
>>   a bus reset;
>>b) unattended deallocation of iso resources, associated with an
>>   fd, as soon as the fd is closed.
>>Resources mean channels and bandwith here.
> 
> 
> a) is a requirement of the ieee 1394 protocol.

This is not completely true. 1394 states, that within the 1 second 
interval you shall not allocate new resources. So if you re-allocate the 
old resources within the one second, you should usually get them (unless 
two busses were merged). But if you re-allocate the resources more than 
one second after the bus reset you do not really violate the 1394 
specification. The only thing is, that you should not continue 
streaming, if you wait too long.

IEC-61883 devices will stop streaming, if the connections are not 
re-established within 1 s. So if I need more then 1 seconde to 
re-allocate resources and re-establish the IEC-61883 connection (by 
incrementing connection counters), there will be a (short) disruption of 
the isochronous data stream, but from the 1394 point of view, everything 
should be OK. (There is of course the problem, that if we wait too long, 
then the probability, that we will get the needed resources, will be 
reduced.)

I also have applications, which try to re-establish isochronous 
connections after bus resets. They are sometimes not able to re-allocate 
the resources within one second. But the reason is usually not the 
latency of userspace programs. The reason is that -- especially if there 
are many connected devices and much traffic after the bus reset -- the 
necessary lock operations at the isochronous resource manager (and at 
the plug control registers of source and sink devices) fail and have to 
be retried several times, until they succeed. This takes sometimes more 
than 1 second.

>   1) the driver handles bus resets with an interrupt handler. Therefore it is able to 
>      reclaim resources within 1 sec. This works regardless of how well written the application 
>      is. Whoever uses my driver - it is guaranteed that he never screws up the 1394 bus!

The problem is, that maybe another device is now responsible for 
allocating the resources.

>   2) The driver recognizes if the application using this driver is gone. It is then able to 
>      shut down the device properly and free the resources allocated for the device. 

The problem is, that maybe another device is responsible to free the 
resources or that the resources should not be freed yet, because there 
are still other listeners...

As I mentioned in a previous mail and also Stefan pointed out, that if 
we do some allocation or deallocation automatically, we _must_ couple 
this with the protocol used to tell the isochronous talker to start/stop 
transmission. So we cannot only allocate/deallocate resources, but we 
would have to performe for instance the complete connection management 
procedures of IEC 61883 (which involve resource management _and_ 
configuration of source/sink devices).

>   2) With the current software, it is impossible to handle badly written apps. If an application crashes or otherwise 
>      fails to handle resources correctly, it renders the 1394 bus unusable for other application or devices. BAD!

The only way to fix this would be to force a bus reset, when the 
application crashes. Then the resources would be free, and if they are 
still needed by other devices, they would have to re-allocate them.

Furthermore, if the application crashes, the isochronous source will -- 
as you already pointed out -- continue streaming. Therefore the 
resources should not be freed, because they are still in use.
They only should be only released, when the source stops streaming 
(either on  command or because of a bus reset).

> So these are the solutions I see: 
> 
>  I) Do the same thing windows does: Write a kernel mode driver for each device ( or device class ). I would consider this 
>     a bad thing to do.
> 
>  II) Implement full resource management capabilities. I am thinking of a user space daemon where applications register and 
>      unregister devices and their bandwidth/channel needs. Also apps should be able to register an un-initialize policy for 
>      devices. 
> 
> What do you think about such a user space daemon?

I do not think, that such daemon would bring much benefit. It can crash 
in the same way as other applications can.
But feel free to design you applications as a client and a server 
process, which communicate somehow (via pipes or sockets or whatever).

Manfred




