Message-ID: <48FF9D2F.7080405@joow.be>
Date: Wed, 22 Oct 2008 23:37:51 +0200
From: Pieter Palmers <pieterp@joow.be>
MIME-Version: 1.0
Subject: Re: ieee1394: Async traffic issues, FCP concurrency problems
References: <48FF2227.7090805@joow.be> <48FF6E63.2090700@joow.be>
	<48FF9223.90906@joow.be> <48FF9C17.7080809@s5r6.in-berlin.de>
In-Reply-To: <48FF9C17.7080809@s5r6.in-berlin.de>
Content-Type: text/plain; charset=ISO-8859-1; format=flowed
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Stefan Richter <stefanr@s5r6.in-berlin.de>
Cc: linux1394-devel <linux1394-devel@lists.sourceforge.net>

Stefan Richter wrote:
> Pieter Palmers wrote:
>> Pieter Palmers wrote:
>>> Pieter Palmers wrote:
>>
>>>> The second issue is that the FCP response memory area is not 
>>>> protected against multiple concurrent accesses. If I have two 
>>>> libraw1394 users that both issue FCP requests, everything goes 
>>>> haywire since the 1394 address space for FCP is written by the two 
>>>> responses at the same time. At least that's how it seems to be. I 
>>>> still have to investigate that too, but again, comments are welcome.
>>> OK, this I have some more info on: the kernel and libraw1394 do 
>>> serialize the usage of the FCP response address by failing the 
>>> raw1394_start_fcp_listen / raw1394_stop_fcp_listen when another 
>>> application is using them. The problem lies in libavc not respecting 
>>> the return values of these calls and still issuing the FCP request 
>>> async write. IOW: even if the kernel informs the application that the 
>>> FCP response memory area is already in use, libavc will issue an FCP 
>>> request to a device, resulting in the device overwriting the response 
>>> for the other application.
>>>
>>> Aside from being fairly unreliable to use, this is also a security 
>>> issue.
>>>
>>> I think the FCP transaction should be executed as a whole in kernel 
>>> space. That would allow some more elaborate error checking and would 
>>> prevent applications from interfering with each other.
> 
> FCP transactions are split transactions; several transactions can 
> overlap.  I don't think that the kernel should or needs to serialize 
> them.  It probably can't do that under realistic conditions anyway 
> because FCP transaction timeouts are perhaps even less well defined and 
> obeyed than IEEE 1394 split transaction timeouts.
> 
> Ideally, there may be arbitrary numbers of application clients which 
> subscribe to FCP_COMMAND and FCP_RESPONSE.  They should cooperatively
>   - respond to requests to FCP_COMMAND according to the subunit_ID in
>     incoming command frames,
>   - respond to requests to FCP_RESPONSE according to the source_ID of
>     the requests and the subunit_ID of the response frames.
> I.e. ignore everything which doesn't have a matching source_ID and/or 
> subunit_ID.
> 
> I have no idea though how well our drivers and libraries handle this. 
> But the theory sounds simple enough to me.
> 
>> more reasons to use kernel level FCP: imagine one application issues 
>> an FCP request, but doesn't wait for the response to come and stops 
>> listening.
>>
>> Another application calls raw1394_start_fcp_listen, and then the 
>> response of the first app comes. The new application thinks this is 
>> the response to it's request, which is of course not correct.
> 
> No problem as long as these applications don't talk to the very same 
> subunit.  If they do, then they will probably get into trouble even if 
> FCP transactions were serialized.

This is not true since FCP responses are written to the firewire memory 
space at a predefined address. If FCP requests are mixed sent from 
multiple applications at the same time, their responses end up in the 
same memory and therefore some of them get lost.

Or am I missing something?

Greets,

Pieter




