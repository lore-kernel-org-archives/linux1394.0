Message-ID: <4848124C.90801@s5r6.in-berlin.de>
Date: Thu, 05 Jun 2008 18:20:28 +0200
From: Stefan Richter <stefanr@s5r6.in-berlin.de>
MIME-Version: 1.0
Subject: Re: [patch] firewire: Try #2: add support for ISO resource management
References: <20080605153131.GA24375@redhat.com>
In-Reply-To: <20080605153131.GA24375@redhat.com>
Content-Type: text/plain; charset=ISO-8859-1; format=flowed
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Jay Fenlason <fenlason@redhat.com>
Cc: linux1394-devel@lists.sourceforge.net, zaitcev@redhat.com

Jay Fenlason wrote:
> Also, ALLOCATE_CHANNEL and FREE_CHANNEL have been replaced by
> ALLOCATE_CHANNELS and FREE_CHANNELS which take bitmaps of channels to
> allocate/free.  This version attempts to allocate all of the channels
> whose bits are set.  A future version may allocate only one of them.

Yep, seems the library and app people tend towards a "get me any one of 
this set of channels".  (Would save userspace to implement a retry loop, 
i.e. it is not vitally important.)

> This version adds support for (if we are the IRM) allocating the
> broadcast channel and manipulating the broadcast channel register on
> all devices attached to the device bus to indicate that the broadcast
> channel is avaliable.

Please split this out into a separate patch.  It is unrelated 
functionality.  And it can be put aside as long as there are neither 
kernelspace nor userspace drivers which issue asynchronous broadcast 
streams.

> Because Stefan Richter's "implement
> broadcast_channel CSR for 1394a compliance" patch is not yet in HEAD,
> this patch includes it.  The version that gets checked in won't, for
> proper author attribution.

Is the committer on strike or what?  Give him a raise.  Or fire him.

> Oh, and the GET_BROADCAST_CHANNEL ioctl now reads our own broadcast
> channel register.

Do we need such an ioctl?  Only a userspace driver which does 
asynchronous broadcast streams needs it.  Since IP over 1394 is a 
standard user of those, it is rather unlikely that a userspace driver 
would AFAICS.

Another algorithm to get the local node's BROADCAST_CHANNEL is:
   - issue FW_CDEV_IOC_GET_INFO with fw_cdev_get_info.bus_reset buffer
   - compare buffer->node_id with buffer->local_node_id
   - if different, try other character device file
   - if same, issue read request for BROADCAST_CHANNEL
Drawbacks are of course more programing overhead in userspace and the 
need to have write permissions to the local node's character device file.

Also, this should IMO a separate patch too.  (If people want this ioctl.)

> This version also implements a SEND_BROADCAST ioctl.  It allows
> coriander to send broadcast requests to multiple cameras at the same
> time.

Maybe call it SEND_BROADCAST_WRITE_REQUEST or so.  "BROADCAST" is a bit 
too unspecific.

> We should discuss what security priveleges all of these
> requests should require.

(Note to self:  Check SBP-2 and RFC 2734 for impact of broadcast write 
requests.  Would be nice if receivers were required to check the 
destination node ID, and even nicer if firmwares actually did so.)

> The GET_{FREE,ALLOCATED}_{CHANNELS,BANDWIDTH} requests are useful for
> bus management apps (imagine a GUI that shows the state of your
> Firewire bus) and automated testing.  Automated testing without them
> is rather difficult, so we should keep them.

How about reusing the ALLOCATE_* ioctls for that?  They should return 
the contents of the respective IRM register after the operation, i.e. a 
struct fw_cdev_event_resource.  If the client is allowed to request no 
channel and no bandwidth in the ALLOCATE_* ioctl, you got the GET_ ioctl.

[...]
> +static int ioctl_send_broadcast(struct client *client, void *buffer)
> +{
[...]
> +	fw_send_request(device->card, &response->transaction,
> +			request->tcode & 0x1f,
> +			device->node->node_id|0x3F,
> +			request->generation,
> +			device->max_speed,

Needs to be SCODE_100 instead of device->max_speed.


I will look at the patch in detail sometime later.
-- 
Stefan Richter
-=====-==--- -==- --=-=
http://arcgraph.de/sr/



