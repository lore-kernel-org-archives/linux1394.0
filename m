Message-ID: <40196C14.30204@ict.tuwien.ac.at>
From: Manfred Weihs <weihs@ict.tuwien.ac.at>
MIME-Version: 1.0
Subject: Re: raw1394 bandwidth allocation
References: <20040128095808.GA8625@localhost>
In-Reply-To: <20040128095808.GA8625@localhost>
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Fri Jan 30 22:25:39 2004
Content-Type: text/plain; charset=us-ascii; format=flowed
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: linux1394 devel <linux1394-devel@lists.sourceforge.net>

Arne Caspari wrote:
> I am curious whether there are plans to add bandwidth allocation code to the raw1394 module. 
> 
> I have already included bandwidth allocation code to my userspace code but there are reasons 
> why it should go into the module: 
> 
> If the application crashes, there is no reliable way to free the resources the app has previously 
> allocated. If you then restart the application, it will deny to open the device again because of 
> low bandwidth. 
> 
> The raw1394 application could free the bandwidth if the fd gets closed. This would at least allow 
> the application to be started again. 

IIRC we already had similar discussions in the past.
When discussing such mechanisms for automatic allocation or deallocation 
of bandwidth two things must be kept in mind (which are sometimes 
forgotten):
1) The device, which is responsible for bandwidth allocation is often 
not the same device, which streams the data. (Like in your example, 
where the PC has to allocate the data and then tell the camera to stream.)
2) The device which allocated the data is not necessarily the device 
which is responsible for freeing the bandwidth. Consider for example 
point-to-point connections according to IEC 61883-1: Device A 
establishes a PtP connection and therefore has to allocate isochronous 
channel and bandwidth. Then device B overlays that connection (it does 
not allocate any iso resources, but only increments the PtP connection 
counters). Now device A breaks its connection (it decrements the PtP 
connection counters, but does not free the resource, because there is 
still the connection of device B). When device B breaks its connection, 
then it will have to free the resources.

So in this scenario it would be a problem, if the resources were freed 
automatically after the application on device A terminates (or crashes). 
Of course we could put the IEC 61883-1 connection management procedures 
into the kernel and make established connections automatically be 
closed, when the fd gets closed. But I do not think, that we want this. 
I think this is a feature, which should typically be implemented in user 
space.

We could add iso resource management functions to libraw1394 (which 
would in fact be wrappers around raw1394_lock), but I do not think, that 
it should be put into the raw1394 kernel module.

The conclusion is, that application may not crash :-)
We cannot ensure that we cleanup every resource allocation correctly. 
Only the application knows, if it has to free resources.

Manfred




