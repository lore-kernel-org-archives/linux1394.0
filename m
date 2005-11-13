Message-ID: <437750D4.4070807@s5r6.in-berlin.de>
From: Stefan Richter <stefanr@s5r6.in-berlin.de>
MIME-Version: 1.0
Subject: sbp2 has to prevent removal of ohci1394/pcilynx (was Re: [PATCH]
 sbp2: check if fwhost is shutting down)
References: <436E4DF0.9060009@s5r6.in-berlin.de>
In-Reply-To: <436E4DF0.9060009@s5r6.in-berlin.de>
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Sun Nov 13 06:46:01 2005
Content-Type: text/plain; charset=us-ascii; format=flowed
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: linux1394-devel@lists.sourceforge.net
Cc: Jody McIntyre <scjody@modernduck.com>

I wrote on 2005-11-13:
>>  static inline int sbp2util_node_is_available(struct 
>> scsi_id_instance_data *scsi_id)
>>  {
>> -    return scsi_id && scsi_id->ne && !scsi_id->ne->in_limbo;
>> +    return scsi_id && scsi_id->ne && !scsi_id->ne->in_limbo &&
>> +           scsi_id->ne->host && !scsi_id->ne->host->is_shutdown;
>>  }
> 
> I had this already in an earlier variant of the sbp2-unload/unplug patch 
> but somehow thought it wasn't necessary. Perhaps I tricked myself during 
> testing.
> 
> Also, what do you think: It is currently possible to unload a low-level 
> driver while SBP-2 devices are connected and perhaps mounted. Should 
> sbp2 somehow take a reference on the scsi_id->ne->host->device to make 
> it impossible to unload the low-level driver as long as the scsi_id is 
> in use?

The answer is Yes.

Not only "modprobe -r ohci1394" (issued manually or by an administrative 
script) will remove the low level driver. Something like "modprobe -r 
dv1394" will do the same.

Nobody wants to loose SBP-2 connections when unloading unrelated 
protocol drivers. I will post a patch for sbp2 soon.

> Of course such a refcounting would not prevent a hot removal of a 
> CardBus adapter, so the above patch is still necessary even with 
> refcounting.

Here I am probably wrong. If I get the refcounting right, 
pci_driver.remove is not called (i.e. host->is_shutdown is never true) 
while sbp2 is attached to a unit on the respective bus.

The patch "sbp2: check if fwhost is shutting down" will then not be of 
any value in conjunction with 1394 CardBus adapters. Jody, I withdraw 
this patch for now; please don't apply it to your git tree.

I will eventually set up a Linux 2.6 machine with CardBus (hopefully 
still this year) and will then look into how sbp2 reacts on ejection or 
suspension of CardBus cards. If nobody else does.
-- 
Stefan Richter
-=====-=-=-= =-== -==-=
http://arcgraph.de/sr/



