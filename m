Message-ID: <4837E7DB.5070208@s5r6.in-berlin.de>
Date: Sat, 24 May 2008 12:03:07 +0200
From: Stefan Richter <stefanr@s5r6.in-berlin.de>
MIME-Version: 1.0
Subject: Re: [patch] firewire: Try #1: add support for ISO resource management
References: <20080513152428.GA6427@redhat.com>
	<4835C6A4.4070801@s5r6.in-berlin.de>
In-Reply-To: <4835C6A4.4070801@s5r6.in-berlin.de>
Content-Type: text/plain; charset=ISO-8859-1; format=flowed
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Jay Fenlason <fenlason@redhat.com>
Cc: linux1394-devel@lists.sourceforge.net

I wrote:
> Jay Fenlason wrote:
>> --- linux-2.6.25.i686/include/linux/firewire-cdev.h    2008-04-16 
>> 22:49:44.000000000 -0400
>> +++ ../../../firewire/firewire-2008-05-06/firewire-cdev.h    
>> 2008-05-09 13:46:30.000000000 -0400
> [...]
>> +/*
>> + * If the IRM is OHCI 1.1 capable, the result field of the corresponding
>> + * IRM_RESPONSE event will contain the channel number of the broadcast
>> + * channel.  On all of the host controllers I have to hand it returns 
>> an error.
>> + * The data and flags fields of the request are ignored.
>> + */
>> +#define FW_IRM_GET_BROADCAST_CHANNEL    0x0a
> 
> It's not OHCI dependent.  IEEE 1394a mandates that all IRMCapable nodes 
> implement the register.
> 
> It's simply still missing from fw-transaction.c::handle_registers().

PS:
Why would userspace want to read the IRM's broadcast_channel?  It seems 
to me that only the /local node's/ broadcast_channel could be of 
importance to certain userspace drivers.
-- 
Stefan Richter
-=====-==--- -=-= ==---
http://arcgraph.de/sr/



