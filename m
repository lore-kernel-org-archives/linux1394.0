Message-ID: <48FF9739.8060804@s5r6.in-berlin.de>
Date: Wed, 22 Oct 2008 23:12:25 +0200
From: Stefan Richter <stefanr@s5r6.in-berlin.de>
MIME-Version: 1.0
Subject: Re: ieee1394: Async traffic issues, FCP concurrency problems
References: <48FF2227.7090805@joow.be> <48FF6E63.2090700@joow.be>
In-Reply-To: <48FF6E63.2090700@joow.be>
Content-Type: text/plain; charset=ISO-8859-1; format=flowed
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Pieter Palmers <pieterp@joow.be>
Cc: linux1394-devel <linux1394-devel@lists.sourceforge.net>

Pieter Palmers wrote:
> Pieter Palmers wrote:
>> Hi all,
>>
>> I'm trying to debug some issues we see with ffado. There are two of 
>> them, one is a race condition type of bug, and another is more conceptual.
> some more information...
> 
>> First:
>>
>> Consider the following dump that results from a raw1394_write call:
>>
>> [16955.564000] ieee1394 0:     send packet, tl: 10, tc: 1, FFC1->FFC0 at 
>> S400: ffc14110 ffc0ffff f0000b00 000c0000
>> [16956.304000] ieee1394 1: received packet, tl: 10, tc: 2, FFC0->FFC1 
>>       : ffc04120 ffc10000 00000000
>> [16956.304000] ieee1394: unsolicited response packet received - no 
>> tlabel match
>>
>> how can this happen? Obviously there is something wrong since we do 
>> expect a response packet. I'm investigating it, but I thought I'd throw 
>> it at the list to see if anyone has inspiration.
> 
> The reason for this is that the device sends a response after the kernel 
> has timed out the request. Since the SPLIT_TIMEOUT entry in the CSR is 
> 100ms, that's the timeout used by the kernel. However the device clearly 
> does not respect this.
> 
> My ad-hoc solution was to increase the minimum timeout to 1 sec, which 
> results in reliable operation. However that's not a decent solution. I'm 
> wondering if it would be possible to change the SPLIT_TIMEOUT value in 
> the CSR from userspace. That would allow me to implement a workaround in 
> ffado itself.

The ieee1394 core supports quadlet write requests to the 
SPLIT_TIMEOUT_HI and SPLIT_TIMEOUT_LO CSRs.  It adapts its own split 
transaction timeout timer accordingly.  firewire-core doesn't implement 
this yet; it's on my ever-growing to-do list.

Less importantly, neither ieee1394 nor firewire-core perform the bus 
manager duty of ensuring that all nodes on the bus have the same 
SPLIT_TIMEOUT_* values.

> A second thing is that when this happens, things should not fall apart, 
> but that's most likely due to the ffado code itself. And partially due 
> to libavc.

I'm glad if the kernel isn't responsible when things fall apart. :-)
-- 
Stefan Richter
-=====-==--- =-=- =-==-
http://arcgraph.de/sr/



