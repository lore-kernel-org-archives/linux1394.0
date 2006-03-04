Message-ID: <44097E48.2080509@joow.be>
From: Pieter Palmers <pieterp@joow.be>
MIME-Version: 1.0
Subject: Re: malloc/free in ISO packet iterator
References: <43B2B6BF.1000009@joow.be> <200603031755.49803.dan@dennedy.org> <200603031838.06138.dan@dennedy.org>
In-Reply-To: <200603031838.06138.dan@dennedy.org>
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Sat Mar  4 03:48:02 2006
Content-Type: text/plain; charset=ISO-8859-1; format=flowed
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Dan Dennedy <dan@dennedy.org>
Cc: linux1394-devel@lists.sourceforge.net

I'll test it.

I was thinking: It probably would make sense to mlock this type of 
timing-critical buffers (if sufficient privileges are available). We 
probably don't want to have these swapped out, because that would almost 
certainly give dropped packets.

OTOH if it is accessed frequently enough (which it probably is when ISO 
traffic is running) it won't get swapped...

But that's also true for the audio buffers in the jackd sound server, 
and they mlock all this type of memory in order to have a predictable 
behaviour (i.e. eliminate the 'probably''s from the previous text).

Any thoughts?

Pieter


Dan Dennedy wrote:
> On Friday 03 March 2006 17:55, Dan Dennedy wrote:
> 
>>On Wednesday 28 December 2005 08:01, Pieter Palmers wrote:
>>
>>>I don't think it is a good idea to include malloc/free inside a timing
>>>critical callback like _raw1394_iso_recv_packets.
>>>In my application I give realtime privileges to the thread doing
>>>raw1394_loop_iterate and therefore this callback runs with realtime
>>>privileges. Functions like malloc etc are not realtime safe.
>>
>>Agreed, so I have not forgotten about this. It is flagged for my TODO list.
>>I just did a quick analysis, and I believe buf_packets of memory can be
>>safely allocated in do_iso_init() and re-used. The change would apply to
>>xmit as well. It will use more memory, but such is life; I'd rather not
>>change the interface.
> 
> 
> I have briefly tested this patch. What do you think?
> 
> Index: src/raw1394_private.h
> ===================================================================
> --- src/raw1394_private.h	(revision 160)
> +++ src/raw1394_private.h	(working copy)
> @@ -43,7 +43,8 @@
>  	raw1394_iso_xmit_handler_t iso_xmit_handler;
>  	raw1394_iso_recv_handler_t iso_recv_handler;
>  
> -        quadlet_t buffer[HBUF_SIZE/4]; /* 2048 */
> +	quadlet_t buffer[HBUF_SIZE/4]; /* 2048 */
> +	void *iso_packet_infos; /* actually a struct raw1394_iso_packet_info* */
>  };
>  
>  struct sync_cb_data {
> Index: src/iso.c
> ===================================================================
> --- src/iso.c	(revision 161)
> +++ src/iso.c	(working copy)
> @@ -152,7 +152,15 @@
>  
>  	handle->iso_state = ISO_STOP;
>  
> -	return 0;			
> +	handle->iso_packet_infos = malloc(buf_packets * sizeof(struct 
> raw1394_iso_packet_info));
> +	if(handle->iso_packet_infos == NULL) {
> +		munmap(handle->iso_buffer, handle->iso_status.config.data_buf_size);
> +		handle->iso_buffer = NULL;
> +		ioctl(handle->fd, RAW1394_IOC_ISO_SHUTDOWN, 0);
> +		return -1;
> +	}
> +
> +	return 0;
>  }
>  
>  int raw1394_iso_xmit_init(raw1394handle_t handle,
> @@ -287,7 +295,7 @@
>  
>  	/* we could potentially send up to stat->n_packets packets */
>  	packets.n_packets = 0;
> -	packets.infos = malloc(stat->n_packets * sizeof(struct 
> raw1394_iso_packet_info));
> +	packets.infos = handle->iso_packet_infos;
>  	if(packets.infos == NULL)
>  		goto out;
>  
> @@ -347,7 +355,6 @@
>  		if(ioctl(handle->fd, RAW1394_IOC_ISO_XMIT_PACKETS, &packets))
>  			retval = -1;
>  	}
> -	free(packets.infos);
>  out:
>  	if(stop_sync) {
>  		if(raw1394_iso_xmit_sync(handle))
> @@ -456,6 +463,11 @@
>  		ioctl(handle->fd, RAW1394_IOC_ISO_SHUTDOWN, 0);
>  	}
>  
> +	if(handle->iso_packet_infos) {
> +		free(handle->iso_packet_infos);
> +		handle->iso_packet_infos = NULL;
> +	}
> +
>  	handle->iso_mode = ISO_INACTIVE;
>  }
>  
> @@ -473,12 +485,12 @@
>  	
>  	/* ask the kernel to fill an array with packet info structs */
>  	packets.n_packets = stat->n_packets;
> -	packets.infos = malloc(packets.n_packets * sizeof(struct 
> raw1394_iso_packet_info));
> +	packets.infos = handle->iso_packet_infos;
>  	if(packets.infos == NULL)
>  		goto out;
>  
>  	if(ioctl(handle->fd, RAW1394_IOC_ISO_RECV_PACKETS, &packets) < 0)
> -		goto out_free;
> +		goto out;
>  
>  	while(stat->n_packets > 0) {
>  		struct raw1394_iso_packet_info *info;
> @@ -519,8 +531,6 @@
>  		if(ioctl(handle->fd, RAW1394_IOC_ISO_RECV_RELEASE_PACKETS, packets_done))
>  			retval = -1;
>  	}
> -out_free:
> -	free(packets.infos);
>  out:	
>  	return retval;
>  }
> 




