Message-ID: <401CD669.5070901@informatik.uni-bremen.de>
From: Arne Caspari <arnem@informatik.uni-bremen.de>
Reply-To: Linux 1394 devel list <linux1394-devel@lists.sourceforge.net>
MIME-Version: 1.0
Subject: Re: raw1394 bandwidth allocation
References: <20040128095808.GA8625@localhost> <40196C14.30204@ict.tuwien.ac.at>
In-Reply-To: <40196C14.30204@ict.tuwien.ac.at>
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Sun Feb  1 02:46:01 2004
Content-Type: text/plain; charset=us-ascii; format=flowed
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Manfred Weihs <weihs@ict.tuwien.ac.at>
Cc: Linux 1394 devel list <linux1394-devel@lists.sourceforge.net>

Manfred Weihs wrote:

> 2) The device which allocated the data is not necessarily the device 
> which is responsible for freeing the bandwidth. Consider for example 
> point-to-point connections according to IEC 61883-1: Device A 
> establishes a PtP connection and therefore has to allocate isochronous 
> channel and bandwidth. Then device B overlays that connection (it does 
> not allocate any iso resources, but only increments the PtP connection 
> counters). Now device A breaks its connection (it decrements the PtP 
> connection counters, but does not free the resource, because there is 
> still the connection of device B). When device B breaks its connection, 
> then it will have to free the resources.

I do not know of such connection counters. Can you give me some details 
where I can find it?

This is how it works in Windows(TM):
All devices are controlled by kernel mode drivers. Among the 
disadvantages of a kernel mode driver, it has the following advantages:
The driver allocates the resources for the device it controlls. If the 
application which uses this driver closes without proper shut down - be 
it that it is a badly written app or it crashes - the driver notices 
that the file handles are closed and frees the resources. In this case 
it is even able to properly shut down the device ( ie. stop streaming ).


To have a similar mechanism at least for the BW would be a great benefit 
for linux applications.



> 
> We could add iso resource management functions to libraw1394 (which 
> would in fact be wrappers around raw1394_lock), but I do not think, that 
> it should be put into the raw1394 kernel module.

The problem is: You can not put it in user space without breaking the 
ieee1394 and other specs. According to the spec, allocated resources 
have to be re-allocated within one second after a bus reset. This is 
because all resources get freed on a bus reset.

While you can easily achieve this in the module, it is impossible for 
the application. Not only it has to make sure it is not busy for more 
than a second for another task - it can also be suspended on user 
request. In this case it can not re-allocate resources. This could lead 
to great mess ( and, as said, is not conformant to the specs ).


  -Arne




