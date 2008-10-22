Message-ID: <48FFA4E2.8090509@s5r6.in-berlin.de>
Date: Thu, 23 Oct 2008 00:10:42 +0200
From: Stefan Richter <stefanr@s5r6.in-berlin.de>
MIME-Version: 1.0
Subject: Re: ieee1394: Async traffic issues, FCP concurrency problems
References: <48FF2227.7090805@joow.be> <48FF6E63.2090700@joow.be>
	<48FF9223.90906@joow.be> <48FF9C17.7080809@s5r6.in-berlin.de>
	<48FF9D2F.7080405@joow.be>
In-Reply-To: <48FF9D2F.7080405@joow.be>
Content-Type: text/plain; charset=ISO-8859-1; format=flowed
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Pieter Palmers <pieterp@joow.be>
Cc: linux1394-devel <linux1394-devel@lists.sourceforge.net>

Pieter Palmers wrote:
> Stefan Richter wrote:
>> Ideally, there may be arbitrary numbers of application clients which 
>> subscribe to FCP_COMMAND and FCP_RESPONSE.  They should cooperatively
>>   - respond to requests to FCP_COMMAND according to the subunit_ID in
>>     incoming command frames,
>>   - respond to requests to FCP_RESPONSE according to the source_ID of
>>     the requests and the subunit_ID of the response frames.
>> I.e. ignore everything which doesn't have a matching source_ID and/or 
>> subunit_ID.
>>
>> I have no idea though how well our drivers and libraries handle this. 
>> But the theory sounds simple enough to me.
>>
>>> more reasons to use kernel level FCP: imagine one application issues 
>>> an FCP request, but doesn't wait for the response to come and stops 
>>> listening.
>>>
>>> Another application calls raw1394_start_fcp_listen, and then the 
>>> response of the first app comes. The new application thinks this is 
>>> the response to it's request, which is of course not correct.
>>
>> No problem as long as these applications don't talk to the very same 
>> subunit.  If they do, then they will probably get into trouble even if 
>> FCP transactions were serialized.
> 
> This is not true since FCP responses are written to the firewire memory 
> space at a predefined address. If FCP requests are mixed sent from 
> multiple applications at the same time, their responses end up in the 
> same memory and therefore some of them get lost.

It works differently:

   - Incoming requests to the FCP CSRs are handled by the AR DMA unit of 
the controller.  There are two AR DMA contexts, one of them for 
requests.  This context puts all arriving requests into a receive buffer 
in buffer-fill mode.  It then fires an interrupt, and the low-level 
drivers interrupt handler (to be precise, a tasklet) looks through the 
buffer descriptors and buffer and passes the data on to the core layer.

   - The core looks at the IEEE 1212 address offset specified in the 
request and searches through its registry of address range handlers to 
figure out who in the upper layers may be interested.

   - Requests to the FCP command and response CSRs are handed over to an 
address range handler of the ieee1394 core itself, and that handler 
furthermore shows the request to each and every highlevel driver which 
registered an FCP handler hook (among them raw1394).  These hooks get to 
look into the data buffer.  They are supposed to make a copy of the data 
if they want to use it later on, because they are executed in tasklet 
context.

   - raw1394's FCP handler looks up which of the userspace clients are 
registered on the respective host and have got an FCP buffer.  All of 
these clients get a copy of the FCP frame and the originating node ID.

So in short,
there is not a single fixed main memory area which backs the FCP CSRs. 
Instead there is just the ever progressing AR DMA buffer.  From that 
buffer, all interested clients get copies of incoming FCP commands or 
responses.

A 1:1 mapping of IEEE 1212 addresses to main memory addresses (and hence 
a direct backing of IEEE 1212 address ranges by corresponding areas in 
main memory) is only done by the physical response unit of OHCI 
controllers.  But this response unit is never used for anything that 
concerns raw1394.
-- 
Stefan Richter
-=====-==--- =-=- =-==-
http://arcgraph.de/sr/



