Message-ID: <48FFA98B.3080803@s5r6.in-berlin.de>
Date: Thu, 23 Oct 2008 00:30:35 +0200
From: Stefan Richter <stefanr@s5r6.in-berlin.de>
MIME-Version: 1.0
Subject: Re: ieee1394: Async traffic issues, FCP concurrency problems
References: <48FF2227.7090805@joow.be> <48FF6E63.2090700@joow.be>
	<48FF9223.90906@joow.be> <48FF9C17.7080809@s5r6.in-berlin.de>
	<48FF9D2F.7080405@joow.be> <48FFA4E2.8090509@s5r6.in-berlin.de>
In-Reply-To: <48FFA4E2.8090509@s5r6.in-berlin.de>
Content-Type: text/plain; charset=ISO-8859-1; format=flowed
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Pieter Palmers <pieterp@joow.be>
Cc: linux1394-devel <linux1394-devel@lists.sourceforge.net>

I wrote:
> Pieter Palmers wrote:
>> This is not true since FCP responses are written to the firewire 
>> memory space at a predefined address. If FCP requests are mixed sent 
>> from multiple applications at the same time, their responses end up in 
>> the same memory and therefore some of them get lost.
> 
> It works differently:
> 
>   - Incoming requests to the FCP CSRs are handled by the AR DMA unit of 
> the controller.  There are two AR DMA contexts, one of them for 
> requests.  This context puts all arriving requests into a receive buffer 
> in buffer-fill mode.

PS:  So, all packets which are taken over by the AR DMA (in contrast to 
physical DMA) are put into the AR context buffer --- packet after packet 
--- in the order of the time of their arrival, irrespective of their 
IEEE 1212 destination offset.
-- 
Stefan Richter
-=====-==--- =-=- =-===
http://arcgraph.de/sr/



