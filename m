Message-ID: <4962549C.40609@s5r6.in-berlin.de>
Date: Mon, 05 Jan 2009 19:42:36 +0100
From: Stefan Richter <stefanr@s5r6.in-berlin.de>
MIME-Version: 1.0
Subject: Re: [PATCH libraw1394] Fix iso_shutdown with juju firewire stack
References: <200812090008.36279.jarod@redhat.com>
In-Reply-To: <200812090008.36279.jarod@redhat.com>
Content-Type: text/plain; charset=ISO-8859-1
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Jarod Wilson <jarod@redhat.com>, Dan Dennedy <dan@dennedy.org>
Cc: linux1394-devel@lists.sourceforge.net

Jarod Wilson wrote on 2008-12-09:
>  void fw_iso_shutdown(fw_handle_t handle)
>  {
>  	munmap(handle->iso.buffer,
>  	       handle->iso.buf_packets * handle->iso.max_packet_size);
> +	if (handle->iso.state != ISO_STOPPED)
> +		fw_iso_stop(handle);
>  	close(handle->iso.fd);
>  	free(handle->iso.packets);
>  	handle->iso.packets = NULL;
> +	handle->iso.fd = -1;
>  }

I was wondering if fw_iso_stop() shouldn't even go before munmap().  But
this only matters if the application runs raw1394_loop_iterate() in a
different thread than fw_iso_shutdown().  Which generally isn't
supported by libraw1394.  Right?
-- 
Stefan Richter
-=====-==--= ---= --=-=
http://arcgraph.de/sr/



