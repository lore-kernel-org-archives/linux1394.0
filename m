From: Jarod Wilson <jarod@redhat.com>
Subject: Re: [PATCH libraw1394] Fix iso_shutdown with juju firewire stack
Date: Mon, 5 Jan 2009 14:25:25 -0500
References: <200812090008.36279.jarod@redhat.com>
	<4962549C.40609@s5r6.in-berlin.de>
In-Reply-To: <4962549C.40609@s5r6.in-berlin.de>
MIME-Version: 1.0
Message-Id: <200901051425.26254.jarod@redhat.com>
Content-Type: text/plain;
  charset="iso-8859-1"
Content-Transfer-Encoding: 7bit
Content-Disposition: inline
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Stefan Richter <stefanr@s5r6.in-berlin.de>
Cc: linux1394-devel@lists.sourceforge.net, Dan Dennedy <dan@dennedy.org>

On Monday 05 January 2009 13:42:36 Stefan Richter wrote:
> Jarod Wilson wrote on 2008-12-09:
> >  void fw_iso_shutdown(fw_handle_t handle)
> >  {
> >  	munmap(handle->iso.buffer,
> >  	       handle->iso.buf_packets * handle->iso.max_packet_size);
> > +	if (handle->iso.state != ISO_STOPPED)
> > +		fw_iso_stop(handle);
> >  	close(handle->iso.fd);
> >  	free(handle->iso.packets);
> >  	handle->iso.packets = NULL;
> > +	handle->iso.fd = -1;
> >  }
> 
> I was wondering if fw_iso_stop() shouldn't even go before munmap().

Initially, I was more or less blindly following the ordering done in the
old stack's iso_shutdown, but did wonder after the fact if it shouldn't
go before the munmap().

> But
> this only matters if the application runs raw1394_loop_iterate() in a
> different thread than fw_iso_shutdown().  Which generally isn't
> supported by libraw1394.  Right?

My particular use case was MythTV, which does seem to handle all raw1394
and iec61883 ops in a single dedicated thread. Haven't looked into it
beyond that. It works as-is for the stuff I care about, so I just let it
be. No objection to moving it though.

-- 
Jarod Wilson
jarod@redhat.com



