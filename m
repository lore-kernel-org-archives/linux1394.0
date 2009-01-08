Message-ID: <4965B140.1060705@s5r6.in-berlin.de>
Date: Thu, 08 Jan 2009 08:54:40 +0100
From: Stefan Richter <stefanr@s5r6.in-berlin.de>
MIME-Version: 1.0
Subject: Re: [PATCH 05/11] firewire: cdev: add ioctls for isochronous resource
	management
References: <tkrat.3905b2754a8fc519@s5r6.in-berlin.de>
	<tkrat.c425621dbf524825@s5r6.in-berlin.de>
In-Reply-To: <tkrat.c425621dbf524825@s5r6.in-berlin.de>
Content-Type: text/plain; charset=ISO-8859-1
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: linux1394-devel@lists.sourceforge.net

I wrote:
> --- linux.orig/include/linux/firewire-cdev.h
> +++ linux/include/linux/firewire-cdev.h
...
>  /**
> + * struct fw_cdev_event_iso_resource - Iso resources were allocated or freed
> + * @closure:	See &fw_cdev_event_common;
> + *		set by %FW_CDEV_IOC_ALLOCATE_ISO_RESOURCE ioctl
> + * @type:	%FW_CDEV_EVENT_ISO_RESOURCE_ALLOCATED or
> + *		%FW_CDEV_EVENT_ISO_RESOURCE_DEALLOCATED
> + * @handle:	Reference by which an allocated resource can be deallocated
> + * @channel:	Isochronous channel which was (de)allocated, if any
> + * @bandwidth:	Bandwidth allocation units which were (de)allocated, if any
> + * @channels_available:  Last known availability of channels
> + * @bandwidth_available: Last known availability of bandwidth

Documentation bug...  I didn't implement these in the end.

> + *
> + * An %FW_CDEV_EVENT_ISO_RESOURCE_ALLOCATED event is sent after an isochronous
> + * resource was allocated at the IRM.  The client has to check @channel and
> + * @bandwidth for whether the allocation actually succeeded.
> + *
> + * @channel is <0 if no channel was allocated.
> + * @bandwidth is 0 if no bandwidth was allocated.
> + *
> + * An %FW_CDEV_EVENT_ISO_RESOURCE_DEALLOCATED event is sent after an isochronous
> + * resource was deallocated at the IRM.  It is also sent when automatic
> + * reallocation after a bus reset failed.
> + */
> +struct fw_cdev_event_iso_resource {
> +	__u64 closure;
> +	__u32 type;
> +	__u32 handle;
> +	__s32 channel;
> +	__s32 bandwidth;
> +};
...
> +/**
> + * struct fw_cdev_allocate_iso_resource - Allocate a channel or bandwidth
> + * @closure:	Passed back to userspace in correponding iso resource events
> + * @channels:	Isochronous channels of which one is to be allocated
> + * @bandwidth:	Isochronous bandwidth units to be allocated
> + * @handle:	Handle to the allocation, written by the kernel
> + *
> + * The %FW_CDEV_IOC_ALLOCATE_ISO_RESOURCE ioctl initiates allocation of an
> + * isochronous channel and/or of isochronous bandwidth at the isochronous
> + * resource manager (IRM).  Only one of the channels specified in @channels is
> + * allocated.  An %FW_CDEV_EVENT_ISO_RESOURCE_ALLOCATED is sent after
> + * communication with the IRM, indicating success or failure in the event data.
> + * The kernel will automatically reallocate the resources after bus resets.
> + * Should a reallocation fail, an %FW_CDEV_EVENT_ISO_RESOURCE_DEALLOCATED event
> + * will be sent.  The kernel will also automatically deallocate the resources
> + * when the file descriptor is closed.
> + *
> + * @channels is a host-endian bitfield with the most significant bit
> + * representing channel 0 and the least significant bit representing channel 63:
> + * 1ULL << (63 - c)
> + *
> + * @bandwidth is expressed in bandwidth allocation units, i.e. the time to send
> + * one quadlet of data (payload or header data) at speed S1600.
> + */
> +struct fw_cdev_allocate_iso_resource {
> +	__u64 closure;
> +	__u64 channels;
> +	__u32 bandwidth;
> +	__u32 handle;
> +};

About the channels parameter:  I chose this layout for it to resemble
that of the IRM's Channels_Available CSR.  OTOH the parameter is
CPU-endian, not big endian.

Should we rather do it the other way around?
 * @channels is a host-endian bitfield with the most significant bit
 * representing channel 63 and the least significant bit representing
 * channel 0:  1ULL << c

-- 
Stefan Richter
-=====-==--= ---= -=---
http://arcgraph.de/sr/



