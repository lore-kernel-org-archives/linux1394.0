Message-ID: <43E4742F.7060609@s5r6.in-berlin.de>
From: Stefan Richter <stefanr@s5r6.in-berlin.de>
MIME-Version: 1.0
Subject: Re: 2.6.16-rc1-mm5: drivers/ieee1394/oui O=... builds broken
References: <20060203000704.3964a39f.akpm@osdl.org> <20060203212507.GR4408@stusta.de> <43E46F1F.9070503@s5r6.in-berlin.de>
In-Reply-To: <43E46F1F.9070503@s5r6.in-berlin.de>
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Sat Feb  4 01:34:01 2006
Content-Type: text/plain; charset=us-ascii; format=flowed
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: linux1394-devel@lists.sourceforge.net
Cc: Adrian Bunk <bunk@stusta.de>, Andrew Morton <akpm@osdl.org>, bcollins@debian.org, scjody@modernduck.com, linux-kernel@vger.kernel.org, sam@ravnborg.org, Johannes Berg <johannes@sipsolutions.net>

(2nd attempt with corrected list of recipients)

I wrote:
> Adrian Bunk wrote:
>> ...
>>   OUI2C   drivers/ieee1394/oui.c
>> /bin/sh: drivers/ieee1394/oui2c.sh: No such file or directory
>> make[3]: *** [drivers/ieee1394/oui.c] Error 127
>>
>> <--  snip  -->
>>
>>
>> The change that broke it is:
>>
>>
>>  quiet_cmd_oui2c = OUI2C   $@
>> -      cmd_oui2c = $(CONFIG_SHELL) $(srctree)/$(src)/oui2c.sh < $< > $@
>> +      cmd_oui2c = $(CONFIG_SHELL) $(src)/oui2c.sh < $< > $@
> 
> 
> How can this be reproduced? IOW which way of building the kernel is broken?


-- 
Stefan Richter
-=====-=-==- --=- --=--
http://arcgraph.de/sr/



