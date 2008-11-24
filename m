Message-ID: <492AEF9D.5010307@s5r6.in-berlin.de>
Date: Mon, 24 Nov 2008 19:17:01 +0100
From: Stefan Richter <stefanr@s5r6.in-berlin.de>
MIME-Version: 1.0
Subject: Re: [PATCH] firewire: us an idr rather than a linked list for
	resources
References: <20081124163728.GA5826@redhat.com>
	<492AEED8.9030102@s5r6.in-berlin.de>
In-Reply-To: <492AEED8.9030102@s5r6.in-berlin.de>
Content-Type: text/plain; charset=ISO-8859-1
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Jay Fenlason <fenlason@redhat.com>
Cc: linux1394-devel@lists.sourceforge.net

I wrote:
> Jay Fenlason wrote:
>> @@ -992,8 +1032,20 @@ static int fw_device_op_release(struct i
>>  	if (client->iso_context)
>>  		fw_iso_context_destroy(client->iso_context);
>>  
>> -	list_for_each_entry_safe(r, next_r, &client->resource_list, link)
>> -		r->release(client, r);
[...]
>>  	/*
>>  	 * FIXME: We should wait for the async tasklets to stop
[...]
> I think there is another race here:  fw_device_op_release() may race
> with transaction completions.  I.e. you have to hold client->lock while
> you release all resources (or at least all transaction resources).

Unless I'm mistaken, this is also a bug in the old code.
-- 
Stefan Richter
-=====-==--- =-== ==---
http://arcgraph.de/sr/



