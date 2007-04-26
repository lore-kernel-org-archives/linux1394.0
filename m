Message-ID: <46312DDE.8070606@oracle.com>
Date: Thu, 26 Apr 2007 15:55:26 -0700
From: Randy Dunlap <randy.dunlap@oracle.com>
MIME-Version: 1.0
Subject: Re: [PATCH -mm] FW: don't use extern on public symbols
References: <20070425224316.b22ed0cd.randy.dunlap@oracle.com>
	<46312BA6.5090202@s5r6.in-berlin.de>
In-Reply-To: <46312BA6.5090202@s5r6.in-berlin.de>
Content-Type: text/plain; charset=ISO-8859-1; format=flowed
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Stefan Richter <stefanr@s5r6.in-berlin.de>
Cc: akpm <akpm@linux-foundation.org>, linux1394-devel@lists.sourceforge.net

Stefan Richter wrote:
> Randy Dunlap wrote:
>> drivers/firewire/fw-device.c:160:25: warning: function 'fw_device_get' with external linkage has definition
>> drivers/firewire/fw-device.c:167:13: warning: function 'fw_device_put' with external linkage has definition
> ...
>> -extern void fw_device_put(struct fw_device *device)
>> +void fw_device_put(struct fw_device *device)
>>  {
>>  	put_device(&device->device);
>>  }
> 
> To which compiler does this suddenly make a difference, and why?

It makes a difference to sparse.  (It's not a sudden change.)

sparse is about attempting to enforce Linux rules, not just C language,
and in Linux, we try to (tend to) not specify 'extern' on identifiers
when it is not needed.  I.e., it will be extern anyway (unless 'static'
is specified), so omit it.

-- 
~Randy
*** Remember to use Documentation/SubmitChecklist when testing your code ***



