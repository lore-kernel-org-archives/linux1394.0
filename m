Message-ID: <482EB981.6080705@s5r6.in-berlin.de>
Date: Sat, 17 May 2008 12:54:57 +0200
From: Stefan Richter <stefanr@s5r6.in-berlin.de>
MIME-Version: 1.0
Subject: Re: Read Configuration Rom
References: <200803041422.59490.jwilson@redhat.com>	<47CDAD6C.1060206@s5r6.in-berlin.de>	<001c01c8b762$d5475900$7fd60b00$@com>	<482DBEAF.4000106@s5r6.in-berlin.de>	<002901c8b79c$aac3f7d0$004be770$@com>	<482E08F8.7050806@s5r6.in-berlin.de>	<482E0CC2.50200@s5r6.in-berlin.de>	<482E0EE9.9000503@s5r6.in-berlin.de>
	<002901c8b807$ba9ecbb0$2fdc6310$@com>
	<482EB885.3030406@s5r6.in-berlin.de>
In-Reply-To: <482EB885.3030406@s5r6.in-berlin.de>
Content-Type: text/plain; charset=ISO-8859-1; format=flowed
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Ben Backx <ben@bbackx.com>
Cc: linux1394-devel@lists.sourceforge.net

> Ben Backx wrote:
>> If I got it right, the rom structure looks like this:
>>
>> Bus information block
>> Root directory
>> - Unit directory
>> -- Textual Leaf containing the brand
>> -- Textual Leaf containing the model name
>>
>> So, now I just have to figure out how to read the second textual leaf.
> 
> Does nodemgr.c::fw_attr_td() make sense?

And if you are lucky, that textual descriptor is pointed to by struct 
unit_directory.model_name_kv.
-- 
Stefan Richter
-=====-==--- -=-= =---=
http://arcgraph.de/sr/



