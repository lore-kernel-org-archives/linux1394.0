Message-ID: <4B322944.4060208@s5r6.in-berlin.de>
Date: Wed, 23 Dec 2009 15:29:24 +0100
From: Stefan Richter <stefanr@s5r6.in-berlin.de>
MIME-Version: 1.0
Subject: Re: [PATCH 1/3] firewire: ohci: fix dual-buffer-mode no-payload IR
	packet	queueing
References: <4B26320E.6050009@ladisch.de>
In-Reply-To: <4B26320E.6050009@ladisch.de>
Content-Type: text/plain; charset=ISO-8859-1
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Clemens Ladisch <clemens@ladisch.de>
Cc: linux1394-devel@lists.sourceforge.net

Clemens Ladisch wrote on 2009-12-14:
> ohci_queue_iso_receive_dualbuffer() uses only the size of the indirect
> payload to determine the number of descriptors.  When there is no
> indirect payload, no DMA descriptors are created, and packet reception
> will silently fail.

Not 100% silently.  The caller will get back an error code.

> To fix this, change the while loop to a do-while loop so that at least
> one descriptor is created in any case.  This requires adding a special
> case for a dual-buffer descriptor without an actual second buffer.

I don't think your proposed fix /is/ a fix.  You are actually...

[...]
> -	/*
> -	 * The controllers I've tested have not worked correctly when
> -	 * second_req_count is zero.  Rather than do something we know won't
> -	 * work, return an error
> -	 */
> -	if (rest == 0)
> -		return -EINVAL;
>  
[...]
> +		if (rest > 0) {
> +			if (p->skip && rest == p->payload_length)
> +				length = 4;
> +			else if (offset + rest < PAGE_SIZE)
> +				length = rest;
> +			else
> +				length = PAGE_SIZE - offset;
> +
> +			db->second_req_count = cpu_to_le16(length);
> +			db->second_res_count = db->second_req_count;
> +			page_bus = page_private(buffer->pages[page]);
> +			db->second_buffer = cpu_to_le32(page_bus + offset);
> +		} else {
> +			length = 0;
> +			/*
> +			 * Using a buffer of size 0 would have undefined
> +			 * results, so we define a dummy buffer inside the
> +			 * header data area.
> +			 */
> +			db->second_req_count = cpu_to_le16(1);
> +			db->second_res_count = db->second_req_count;
> +			db->second_buffer = db->first_buffer;
> +		}

...silently (100% this time) replacing a queue_packet with n bytes
header and 0 bytes payload by one with n bytes header and 1 byte
payload.  That's arguably not what the caller wanted.

The existing code (since Jay's fix) does the right thing:  It tells the
caller that this IR context does not support 0 bytes payload.  (Well, we
could say -ENOSYS instead of -EINVAL to stress this point, but these are
details.)

Second, requesting n bytes header and 0 bytes data seems nonsensical to
me.  Jay's fix added support of this in packet-per-buffer mode but he
did so without having to add special handling.  Instead, that part of
his patch...

>> @@ -2271,7 +2277,7 @@ static int ohci_queue_iso_receive_packet
>>  					unsigned long payload)
>>  {
>>  	struct iso_context *ctx = container_of(base, struct iso_context, base);
>> -	struct descriptor *d = NULL, *pd = NULL;
>> +	struct descriptor *d, *pd;
>>  	struct fw_iso_packet *p = packet;
>>  	dma_addr_t d_bus, page_bus;
>>  	u32 z, header_z, rest;
>> @@ -2309,8 +2315,9 @@ static int ohci_queue_iso_receive_packet
>>  		d->data_address = cpu_to_le32(d_bus + (z * sizeof(*d)));
>>  
>>  		rest = payload_per_buffer;
>> +		pd = d;
>>  		for (j = 1; j < z; j++) {
>> -			pd = d + j;
>> +			pd++;
>>  			pd->control = cpu_to_le16(DESCRIPTOR_STATUS |
>>  						  DESCRIPTOR_INPUT_MORE);

...actually doubles as a cleanup since it gets rid of the NULL
initialization.
-- 
Stefan Richter
-=====-==--= ==-- =-===
http://arcgraph.de/sr/



