Message-ID: <4565FE7C.3030407@s5r6.in-berlin.de>
Date: Thu, 23 Nov 2006 21:03:08 +0100
From: Stefan Richter <stefanr@s5r6.in-berlin.de>
MIME-Version: 1.0
Subject: Re: [ieee1394] Consolidate driver registering
References: <1164308388.5331.83.camel@gullible>
	<4565FA2E.3000802@s5r6.in-berlin.de>
In-Reply-To: <4565FA2E.3000802@s5r6.in-berlin.de>
Content-Type: text/plain; charset=ISO-8859-1
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Ben Collins <ben.collins@ubuntu.com>
Cc: linux1394-devel@lists.sourceforge.net

I wrote:
> [...]
>> -EXPORT_SYMBOL(hpsb_register_protocol);
>> +EXPORT_SYMBOL(__hpsb_register_protocol);
>>  EXPORT_SYMBOL(hpsb_unregister_protocol);
>> -EXPORT_SYMBOL(ieee1394_bus_type);
>>  #ifdef CONFIG_IEEE1394_EXPORT_FULL_API
>>  EXPORT_SYMBOL(nodemgr_for_each_host);
>>  #endif
> [...]
> 
> There is one issue that should be clarified now: This change will break
> dfg1394 alias video_2_1394_1.3.

PS: Of course only the "-EXPORT_SYMBOL(ieee1394_bus_type);" part will
break it since you are still providing hpsb_register_protocol as an
inline function.
-- 
Stefan Richter
-=====-=-==- =-== =-===
http://arcgraph.de/sr/



