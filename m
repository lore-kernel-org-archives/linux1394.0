Message-ID: <482D3E44.6060208@s5r6.in-berlin.de>
Date: Fri, 16 May 2008 09:56:52 +0200
From: Stefan Richter <stefanr@s5r6.in-berlin.de>
MIME-Version: 1.0
Subject: Re: [patch] try #1: prevent userspace from accessing shut down devices
References: <20080515220457.GA3582@redhat.com>
	<482D2C72.4090707@s5r6.in-berlin.de>
In-Reply-To: <482D2C72.4090707@s5r6.in-berlin.de>
Content-Type: text/plain; charset=ISO-8859-1; format=flowed
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Jay Fenlason <fenlason@redhat.com>
Cc: linux1394-devel@lists.sourceforge.net

I wrote:
> Jay Fenlason wrote:
>> @@ -113,6 +113,8 @@ static int fw_device_op_open(struct inod
>>      if (device == NULL)
>>          return -ENODEV;
>>  
>> +    if (fw_device_is_shutdown(device))
>> +        return -ENXIO;
>>      client = kzalloc(sizeof(*client), GFP_KERNEL);
>>      if (client == NULL) {
>>          fw_device_put(device);
> 
> There is a reference leaking here.
> 
> Do we need this hunk anyway?  There is only a small time window between 
> when the core sets shutdown device state and when it removes it from the 
> IDR tree.

I will check if gscanbus hits this window.  I suppose gscanbus is an 
application which quickly opens device files after a bus reset event.
-- 
Stefan Richter
-=====-==--- -=-= =----
http://arcgraph.de/sr/



