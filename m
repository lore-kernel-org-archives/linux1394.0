Message-ID: <4B22E745.3010301@s5r6.in-berlin.de>
Date: Sat, 12 Dec 2009 01:43:49 +0100
From: Stefan Richter <stefanr@s5r6.in-berlin.de>
MIME-Version: 1.0
Subject: Re: [RFC PATCH firewire] Add support for buffer-fill and multichannel
	receive ISO modes
References: <20091211221829.GE15837@redhat.com>
In-Reply-To: <20091211221829.GE15837@redhat.com>
Content-Type: text/plain; charset=ISO-8859-1
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Jay Fenlason <fenlason@redhat.com>
Cc: linux1394-devel@lists.sourceforge.net

Jay Fenlason wrote:
> Should we restrict MULTICHANNEL receive to root?  It can interfere
> with other receive contexts by stealing their packets.

No restriction necessary.  The clients figure out who wants to receive
which channel, and then they do so.

(An isochronous reception mode that is available to root only would be
useless anyway.  Nobody wants root to perform FireWire data acquisition.)

> Do we need a GET_CHANNELS to go with SET_CHANNELS on multichannel?

No, because the client still knows what it did a minute ago.

> The next challenge will be to make libraw1394 or ffado or something
> use the new modes.

libraw1394 could presumably use multichannel IR, but nobody cares.
(More on this below.)

I don't know if anybody is going to want to add multichannel to existing
libraw1394 based FFADO streaming.  I think the next bigger change to
FFADO streaming is rather supposed to gain a kernel streaming component
which interfaces with userspace through ALSA (plus a configuration
interface of some sort), not through firewire-cdev.

> --- linux-2.6.32/include/linux/firewire-cdev.h.orig	2009-12-11 14:49:14.000000000 -0500
> +++ linux-2.6.32/include/linux/firewire-cdev.h	2009-12-11 15:32:23.000000000 -0500
[...]
> + * Note that there are hardware-defined limits on the number of contexts
> + * available.  For example, most devices have only a single multichannel
> + * receiver.

Per OHCI, "most" == all.

> --- linux-2.6.32/include/linux/firewire.h.orig	2009-12-11 14:50:20.000000000 -0500
> +++ linux-2.6.32/include/linux/firewire.h	2009-12-11 15:39:45.000000000 -0500
> @@ -364,9 +364,16 @@
>  	u32 header[0];
>  };
>  
> +/* These must match firewire-cdev.h */
>  #define FW_ISO_CONTEXT_TRANSMIT	0
>  #define FW_ISO_CONTEXT_RECEIVE	1
[...]
> +/* These must match firewire-cdev.h */
>  #define FW_ISO_CONTEXT_MATCH_TAG0	 1
>  #define FW_ISO_CONTEXT_MATCH_TAG1	 2
>  #define FW_ISO_CONTEXT_MATCH_TAG2	 4

Which is kind of sad.

> --- linux-2.6.32/drivers/firewire/ohci.c.orig	2009-12-11 16:17:31.000000000 -0500
> +++ linux-2.6.32/drivers/firewire/ohci.c	2009-12-11 16:30:29.000000000 -0500
> @@ -1907,6 +1907,32 @@ static int handle_ir_packet_per_buffer(s
>  	return 1;
>  }
>  
> +static int handle_ir_fill_buffer(struct context *context,
> +				       struct descriptor *d,
> +				       struct descriptor *last)

OHCI calls it "buffer fill".

Anyway.  I for one am more interested in keeping things down to the
actually required minimum.  Which means:

  - RSN I am going to send a patch which removes dualbuffer.  This is in
    order to make the IR part of the ABI 100% predictable, and it
    reduces code size.  In addition (but that does your patch too), it
    removes a DMA mode from the default way of operation which
    dangerously little tested by hardware engineers.

    If somebody needs dualbuffer back in the future, he can get the code
    back very easily by starting with a reverting patch, then make it an
    explicit option similar to your patch.

  - We should probably never offer buffer-fill as an option on its own
    in the ABI.  At most, we should offer multichannel IR which
    necessarily needs to be buffer-fill.

    However, multichannel should not be added to the ABI before we
    _know_ that it is going to be needed there.  Even if an audio
    kernel streaming component is being added and that brings
    multichannel, we should not add it automatically to the ABI.

Small is beautiful.
-- 
Stefan Richter
-=====-==--= ==-- -==--
http://arcgraph.de/sr/



