Message-ID: <4CC924DB.6060206@s5r6.in-berlin.de>
Date: Thu, 28 Oct 2010 09:23:07 +0200
From: Stefan Richter <stefanr@s5r6.in-berlin.de>
MIME-Version: 1.0
Subject: Re: [PATCH libraw1394 2/4] Refresh local_device ptr upon bus resets
	and	device adds
References: <1288186060-3100-1-git-send-email-phurley@charter.net>
In-Reply-To: <1288186060-3100-1-git-send-email-phurley@charter.net>
Content-Type: text/plain; charset=ISO-8859-1
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Peter Hurley <phurley@charter.net>
Cc: linux1394-devel@lists.sourceforge.net

Peter Hurley wrote:
> The local_device may become out of sync with the devices[]
> array after bus resets and device adds. Ensure it stays synchronized.

It cannot get out of sync at bus rest or device add.  It can only get stale
when the local node is being removed by the kernel.  At that point, is the
libraw1394 port that the application chose still valid?

> 
> Signed-off-by: Peter Hurley <phurley@charter.net>
> ---
>  src/fw.c |    7 +++++++
>  1 files changed, 7 insertions(+), 0 deletions(-)
> 
> diff --git a/src/fw.c b/src/fw.c
> index 26bc85a..9eda999 100644
> --- a/src/fw.c
> +++ b/src/fw.c
> @@ -293,6 +293,9 @@ handle_device_event(raw1394handle_t handle,
>  		fwhandle->devices[i].node_id = u->bus_reset.node_id;
>  		fwhandle->devices[i].generation = u->bus_reset.generation;
>  
> +		if (u->bus_reset.node_id == u->bus_reset.local_node_id)
> +			fwhandle->local_device = &fwhandle->devices[i];
> +
>  		memcpy(&fwhandle->reset, &u->bus_reset, sizeof fwhandle->reset);
>  		return fwhandle->bus_reset_handler(handle,
>  						 u->bus_reset.generation);

A juju fd will always be associated with the same node (not node ID) for its
entire lifetime.  That is, if an fd was not the local node when you opened it,
it will never suddenly become local node before you close it.

(This is also true for a /dev/fw* file, but a file may be deleted and a new
one with the same name created while an application isn't looking.  Hence file
names are not reliable to pick particular nodes.)

> @@ -425,6 +428,10 @@ handle_inotify(raw1394handle_t handle, struct epoll_closure *ec,
>  		return -1;
>  	}
>  
> +	if (reset.node_id == reset.local_node_id)
> +		fwhandle->local_device = &fwhandle->devices[i];
> +
> +
>  	return 0;
>  }
>  

I am not sure about this one.  As I said, this one can only happen if the
local node's fd became a case for handle_lost_device().  Which is a rather
special case that may require more or other measures.

A pro pos.  Shouldn't handle_inotify() ignore any device whose info.card is
not the same as fwhandle->ports[port].card, with port being the one that was
chosen by fw_set_port?
-- 
Stefan Richter
-=====-==-=- =-=- ===--
http://arcgraph.de/sr/



