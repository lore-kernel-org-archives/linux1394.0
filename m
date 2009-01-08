Message-ID: <4965B240.2090607@s5r6.in-berlin.de>
Date: Thu, 08 Jan 2009 08:58:56 +0100
From: Stefan Richter <stefanr@s5r6.in-berlin.de>
MIME-Version: 1.0
Subject: Re: [PATCH 05/11] firewire: cdev: add ioctls for isochronous resource
	management
References: <tkrat.3905b2754a8fc519@s5r6.in-berlin.de>
	<tkrat.c425621dbf524825@s5r6.in-berlin.de>
	<4965B140.1060705@s5r6.in-berlin.de>
In-Reply-To: <4965B140.1060705@s5r6.in-berlin.de>
Content-Type: text/plain; charset=ISO-8859-1
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: linux1394-devel@lists.sourceforge.net

I wrote:
>> + * struct fw_cdev_event_iso_resource - Iso resources were allocated or freed
>> + * @closure:	See &fw_cdev_event_common;
>> + *		set by %FW_CDEV_IOC_ALLOCATE_ISO_RESOURCE ioctl
>> + * @type:	%FW_CDEV_EVENT_ISO_RESOURCE_ALLOCATED or
>> + *		%FW_CDEV_EVENT_ISO_RESOURCE_DEALLOCATED
>> + * @handle:	Reference by which an allocated resource can be deallocated
>> + * @channel:	Isochronous channel which was (de)allocated, if any
>> + * @bandwidth:	Bandwidth allocation units which were (de)allocated, if any
>> + * @channels_available:  Last known availability of channels
>> + * @bandwidth_available: Last known availability of bandwidth
> 
> Documentation bug...  I didn't implement these in the end.

By "these" I mean channels_available and bandwidth_available.

...
>> +struct fw_cdev_event_iso_resource {
>> +	__u64 closure;
>> +	__u32 type;
>> +	__u32 handle;
>> +	__s32 channel;
>> +	__s32 bandwidth;
>> +};
-- 
Stefan Richter
-=====-==--= ---= -=---
http://arcgraph.de/sr/



