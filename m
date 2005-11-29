Message-ID: <438CC297.1080009@s5r6.in-berlin.de>
From: Stefan Richter <stefanr@s5r6.in-berlin.de>
MIME-Version: 1.0
Subject: Re: Fwd: Dropped ISO Packets
References: <CEDAB32C-F6D3-4B3B-AB9A-6A4B0194D1C7@cs.yorku.ca> <5F27E623-B7E8-42FE-A091-34D1FF64B0A1@cs.yorku.ca> <438CB8E8.7080105@s5r6.in-berlin.de>
In-Reply-To: <438CB8E8.7080105@s5r6.in-berlin.de>
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Tue Nov 29 13:08:05 2005
Content-Type: text/plain; charset=us-ascii; format=flowed
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: linux1394-devel@lists.sourceforge.net
Cc: Andrew Hogue <hogue@cs.yorku.ca>

I wrote
> Andrew Hogue wrote:
>> Yes, I understand why it would drop the packets, however this causes  
>> a huge problem for me.

PS: Maybe it is not an issue of latency of interrupt handlers but of IO 
latency.
>  - check the IO subsystem, DMA should be enabled
Also, there are special harddisk models for audio/video applications 
which have different firmware, e.g. do not pause long for recalibration 
etc. OTOH, I guess that buffer size should be able to compensate most of 
IO latencies.
-- 
Stefan Richter
-=====-=-=-= =-== ===-=
http://arcgraph.de/sr/



