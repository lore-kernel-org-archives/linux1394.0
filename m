Message-ID: <48FF6E63.2090700@joow.be>
Date: Wed, 22 Oct 2008 20:18:11 +0200
From: Pieter Palmers <pieterp@joow.be>
MIME-Version: 1.0
Subject: Re: ieee1394: Async traffic issues, FCP concurrency problems
References: <48FF2227.7090805@joow.be>
In-Reply-To: <48FF2227.7090805@joow.be>
Content-Type: text/plain; charset=ISO-8859-1; format=flowed
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: linux1394-devel <linux1394-devel@lists.sourceforge.net>

Pieter Palmers wrote:
> Hi all,
> 
> I'm trying to debug some issues we see with ffado. There are two of 
> them, one is a race condition type of bug, and another is more conceptual.
some more information...

> 
> First:
> 
> Consider the following dump that results from a raw1394_write call:
> 
> [16955.564000] ieee1394 0:     send packet, tl: 10, tc: 1, FFC1->FFC0 at 
> S400: ffc14110 ffc0ffff f0000b00 000c0000
> [16956.304000] ieee1394 1: received packet, tl: 10, tc: 2, FFC0->FFC1 
>       : ffc04120 ffc10000 00000000
> [16956.304000] ieee1394: unsolicited response packet received - no 
> tlabel match
> 
> how can this happen? Obviously there is something wrong since we do 
> expect a response packet. I'm investigating it, but I thought I'd throw 
> it at the list to see if anyone has inspiration.

The reason for this is that the device sends a response after the kernel 
has timed out the request. Since the SPLIT_TIMEOUT entry in the CSR is 
100ms, that's the timeout used by the kernel. However the device clearly 
does not respect this.

My ad-hoc solution was to increase the minimum timeout to 1 sec, which 
results in reliable operation. However that's not a decent solution. I'm 
wondering if it would be possible to change the SPLIT_TIMEOUT value in 
the CSR from userspace. That would allow me to implement a workaround in 
ffado itself.

A second thing is that when this happens, things should not fall apart, 
but that's most likely due to the ffado code itself. And partially due 
to libavc.

> 
> The second issue is that the FCP response memory area is not protected 
> against multiple concurrent accesses. If I have two libraw1394 users 
> that both issue FCP requests, everything goes haywire since the 1394 
> address space for FCP is written by the two responses at the same time. 
> At least that's how it seems to be. I still have to investigate that 
> too, but again, comments are welcome.

OK, this I have some more info on: the kernel and libraw1394 do 
serialize the usage of the FCP response address by failing the 
raw1394_start_fcp_listen / raw1394_stop_fcp_listen when another 
application is using them. The problem lies in libavc not respecting the 
return values of these calls and still issuing the FCP request async 
write. IOW: even if the kernel informs the application that the FCP 
response memory area is already in use, libavc will issue an FCP request 
to a device, resulting in the device overwriting the response for the 
other application.

Aside from being fairly unreliable to use, this is also a security issue.

I think the FCP transaction should be executed as a whole in kernel 
space. That would allow some more elaborate error checking and would 
prevent applications from interfering with each other.

Any thoughts?

Greets,

Pieter



