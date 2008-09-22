Message-ID: <48D8096F.9000309@s5r6.in-berlin.de>
Date: Mon, 22 Sep 2008 23:09:03 +0200
From: Stefan Richter <stefanr@s5r6.in-berlin.de>
MIME-Version: 1.0
Subject: Re: [patch] v3: add support for ISO resource management
References: <20080909205955.GB3954@redhat.com>
	<48D7F28A.1000600@s5r6.in-berlin.de>
In-Reply-To: <48D7F28A.1000600@s5r6.in-berlin.de>
Content-Type: text/plain; charset=ISO-8859-1; format=flowed
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Jay Fenlason <fenlason@redhat.com>
Cc: linux1394-devel@lists.sourceforge.net

I wrote:
> Jay Fenlason wrote on 2008-09-09:
>> @@ -990,16 +1224,23 @@ static int fw_device_op_release(struct i
...
>> +    list_for_each_entry_safe(rr, next_rr, &client->iso_resource_list,
>> +                 iso_resource_list) {
>> +        free_iso_resource(rr);
>> +        wait_for_completion(&client->deallocation_done);
>> +    }
> 
> I'm afraid this won't work as you intended.  wait_for_completion will 
> only wait for the first iso resource release.  It won't wait anymore for 
> any subsequent releases.

Could perhaps be a waitqueue, waiting for list_empty after the list 
iteration.
-- 
Stefan Richter
-=====-==--- =--= =-==-
http://arcgraph.de/sr/



