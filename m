Date: Sat, 22 Oct 2011 14:34:19 +0200
From: Stefan Richter <stefanr@s5r6.in-berlin.de>
Subject: libraw1394 bus reset handler breakage (was [PATCH libraw1394 1/4]
	Removed early return from fw backend bus reset handling)
Message-ID: <20111022143419.29cb6723@stein>
In-Reply-To: <1288185953-3015-1-git-send-email-phurley@charter.net>
References: <1288185953-3015-1-git-send-email-phurley@charter.net>
Mime-Version: 1.0
Content-Type: text/plain; charset=US-ASCII
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Peter Hurley <phurley@charter.net>
Cc: linux1394-devel@lists.sourceforge.net

On Oct 27 2010 Peter Hurley wrote:
> The early out branch was left-over from before differentiated file
> permissions. Should have been removed with commit a59532c835c2a0c40.
> 
> Signed-off-by: Peter Hurley <phurley@charter.net>
> ---
>  src/fw.c |    3 ---
>  1 files changed, 0 insertions(+), 3 deletions(-)
> 
> diff --git a/src/fw.c b/src/fw.c
> index 9e942da..26bc85a 100644
> --- a/src/fw.c
> +++ b/src/fw.c
> @@ -293,9 +293,6 @@ handle_device_event(raw1394handle_t handle,
>  		fwhandle->devices[i].node_id = u->bus_reset.node_id;
>  		fwhandle->devices[i].generation = u->bus_reset.generation;
>  
> -		if (u->bus_reset.node_id != u->bus_reset.local_node_id)
> -			return 0;
> -
>  		memcpy(&fwhandle->reset, &u->bus_reset, sizeof fwhandle->reset);
>  		return fwhandle->bus_reset_handler(handle,
>  						 u->bus_reset.generation);

You are right that commit a59532c835c2a0c40 "Work without permission to
access local node's /dev/fw*" missed to update handle_device_event() case
FW_CDEV_EVENT_BUS_RESET.

However, the proposed change is wrong AFAICT.  After his removal,
handle->mode.fw->bus_reset_handler() will be called multiple times for the
same bus reset.  This is not a problem with default_bus_reset_handler()
but it will likely be a problem with custom bus reset handlers.

The current code is worse though since
handle->mode.fw->bus_reset_handler() might not be called at all, ever.

However, even before commit a59532c835c2a0c40 the behavior of the juju
backend was less than perfect:  The bus reset handler could be called
before all fwhandle->devices[i].node_id and .generation were updated.
Hence, a custom bus reset handler which needed to access affected nodes
would have to have a retry loop which implicitly processes leftover
FW_CDEV_EVENT_BUS_RESET events.

So we need to come up with a fix that lets handle_device_event() call the
bus reset handler once for any bus reset (that is reported by the
kernel).  On top of that, we should look into a possibility to call the
bus reset handler /after/ all fwhandle->devices[] to which we have access
to have had their bus reset events processed.
-- 
Stefan Richter
-=====-==-== =-=- =-==-
http://arcgraph.de/sr/



