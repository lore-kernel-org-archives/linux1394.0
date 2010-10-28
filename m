Message-ID: <4CC92620.3070802@s5r6.in-berlin.de>
Date: Thu, 28 Oct 2010 09:28:32 +0200
From: Stefan Richter <stefanr@s5r6.in-berlin.de>
MIME-Version: 1.0
Subject: Re: [PATCH libraw1394 4/4] Process multiple inotify events
References: <1288186188-3192-1-git-send-email-phurley@charter.net>
In-Reply-To: <1288186188-3192-1-git-send-email-phurley@charter.net>
Content-Type: text/plain; charset=ISO-8859-1
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Peter Hurley <phurley@charter.net>
Cc: linux1394-devel@lists.sourceforge.net

Peter Hurley wrote:
> If multiple inotify events are presented, process *all* of them.
> This can happen when several device adds are pushed simultaneously.
> handle_inotify() was refactored.
> 
> Signed-off-by: Peter Hurley <phurley@charter.net>
> ---
>  src/fw.c |   44 +++++++++++++++++++++++++++++++-------------
>  1 files changed, 31 insertions(+), 13 deletions(-)
> 
> diff --git a/src/fw.c b/src/fw.c
> index 47fd1d1..fc81402 100644
> --- a/src/fw.c
> +++ b/src/fw.c
> @@ -359,37 +359,32 @@ handle_device_event(raw1394handle_t handle,
>  }
>  
>  static int
> -handle_inotify(raw1394handle_t handle, struct epoll_closure *ec,
> -	       __uint32_t events)
> +process_inotify_event(fw_handle_t fwhandle, struct inotify_event *event)
>  {
> -	fw_handle_t fwhandle = handle->mode.fw;
> -	struct inotify_event *event;
>  	char filename[32];
>  	struct fw_cdev_get_info info;
>  	struct fw_cdev_event_bus_reset reset;
>  	struct epoll_event ep;
> -	int i, len, fd, phy_id, fname_str_sz;
> +	int i, fd, phy_id, fname_str_sz;
>  
> -	event = (struct inotify_event *) fwhandle->buffer;
> -	len = read(fwhandle->inotify_fd, event, BUFFER_SIZE);
>  	if (!(event->mask & IN_CREATE))
> -		return -1;
> +		return 0;
>  	if (!is_fw_device_name(event->name))
>  		return 0;
>  	snprintf(filename, sizeof filename, FW_DEVICE_DIR "/%s", event->name);
>  	fd = open(filename, O_RDWR);
>  	if (fd < 0) {
>  		switch (errno) {
> -		case ENOENT:
> +		  case ENOENT:
>  			/* Huh, it disappeared before we could
>  			 * open it. */
>  			return 0;
> -		case EACCES:
> +		  case EACCES:
>  			/* We don't have permission to talk to
>  			 * this device, maybe it's a storage
>  			 * device. */
>  			return 0;
> -		default:
> +		  default:
>  			/* Anything else is bad news. */
>  			return -1;
>  		}
> @@ -428,14 +423,37 @@ handle_inotify(raw1394handle_t handle, struct epoll_closure *ec,
>  		fwhandle->devices[i].fd = -1;
>  		return -1;
>  	}
> -
>  	if (reset.node_id == reset.local_node_id)
>  		fwhandle->local_device = &fwhandle->devices[i];
>  
> -
>  	return 0;
>  }
>  
> +static int
> +handle_inotify(raw1394handle_t handle, struct epoll_closure *ec,
> +	       __uint32_t events)
> +{
> +	fw_handle_t fwhandle = handle->mode.fw;
> +	struct inotify_event *event;
> +	int len;
> +	int ret_val = 0;
> +
> +	event = (struct inotify_event *) fwhandle->buffer;
> +	len = read(fwhandle->inotify_fd, event, BUFFER_SIZE);
> +	
> +	while (len >= sizeof(struct inotify_event)) {
> +
> +		ret_val = process_inotify_event(fwhandle, event);
> +		if (ret_val == -1)
> +			break;
> +		len -= sizeof(struct inotify_event) + event->len;
> +		event = (struct inotify_event*) ((char*)event +
> +				(sizeof(struct inotify_event) + event->len));
> +	}
> +
> +	return ret_val;
> +}
> +
>  int fw_loop_iterate(raw1394handle_t handle)
>  {
>  	int i, count, retval = 0;

Looks good overall.  Could be something for the imminent 2.0.6 release.

I might manipulate some whitespace when I commit.  I prefer to apply kernel
code style conventions to libraw1394.
-- 
Stefan Richter
-=====-==-=- =-=- ===--
http://arcgraph.de/sr/



