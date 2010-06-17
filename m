Message-ID: <4C1A732F.1010803@s5r6.in-berlin.de>
Date: Thu, 17 Jun 2010 21:10:39 +0200
From: Stefan Richter <stefanr@s5r6.in-berlin.de>
MIME-Version: 1.0
Subject: FCP showstopper bug in firewire-cdev ABI (was [PATCH] GET_REQUEST_INFO
	ioctl)
References: <20100607213205.GA1109@redhat.com>
In-Reply-To: <20100607213205.GA1109@redhat.com>
Content-Type: text/plain; charset=ISO-8859-1
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: linux1394-devel@lists.sourceforge.net
Cc: Jay Fenlason <fenlason@redhat.com>

Arnold noticed that it is still impossible to run two FireWire audio
devices together with ffado + libraw1394 + juju.

I noticed that it is even impossible to run one FireWire audio device
together with another AV/C or IIDC device with ffado + libraw1394 + juju
because FCP transactions fail than die to mismatch of target node ID of
the FCP request with source node ID of the FCP response.

In short, it is the kernel's fault (and libraw139's to some degree, but
ultimately libraw1394 can't compensate for the kernel flaw yet), whereas
ffado does everything correctly WRT FCP transactions from what I saw so far.

Jay Fenlason wrote on 2010-06-07:
> This adds support for an ioctl to get additional information about an
> incoming request from a remote device.
[...]
> +/**
> + * struct fw_cdev_get_request_info - get info about an incoming request
> + * @handle:	Handle of the request to get info on
> + * @source_card:	card that the request was received on
> + * @source_generation:	generation of the request on the source device
> + * @source_node_id:		node_id of the remote device
> + * @speed:	Speed the request was received at
> + * @destination_node_id:	node_id of the local node
> + *
> + * The %FW_CDEV_IOC_GET_REQUEST_INFO ioctl gets information about an
> + * incoming request that for which the client has received a
> + * %FW_CDEV_EVENT_REQUEST event but has not yet done a
> + * %%FW_CDEV_IOC_SEND_RESPONSE ioctl.  The auxiliary information returned here
> + * may be needed to perform additional communication with the remote device.
> + * (for example, if the incoming request was an FCP request), the client
> + * needs to do a SEND_REQUEST to the FCP_RESPONSE region on the remote
> + * device in order to respond.  It is the application's responsibility to
> + * open the appropriate /dev/fw* entry for the remote device.
> + */
> +struct fw_cdev_get_request_info {
> +	__u32 handle;
> +	__u32 source_card;
> +	__u32 source_generation;
> +	__u32 source_node_id;
> +	__u32 speed;
> +	__u32 destination_node_id;
> +};

The current absence of source_node_id in struct fw_cdev_event_request
does not only cause an inability to talk with remote devices.

It causes also a high probability of FCP transaction timeouts
  - if more than one accessible /dev/fw* exists on the bus *and*
  - if the FCP requester looks at the sender node ID of an FCP
    response.

It appears as if several FCP requesters (gscanbus, dvgrab, kino) do not
check sender node ID --- or they do but were lucky so far in my tests to
get a correct sender node ID from juju + libraw1394.  But FFADO *does*
check sender node ID.  Yet juju does not tell its clients the sender
node ID, and libraw1394's juju backend does the following:

raw1394.h::
typedef int (*fcp_handler_t)(raw1394handle_t, nodeid_t nodeid,
		int response, size_t length, unsigned char *data);

eventloop.c::  // linux1394 backend
int ieee1394_loop_iterate(struct raw1394_handle *handle)
[...]
        case RAW1394_REQ_FCP_REQUEST:
                if (ihandle->fcp_handler) {
                        retval = ihandle->fcp_handler(handle,
				req.misc & 0xffff, // <- sender!
				req.misc >> 16, // FCP_rsp or _rq
				req.length,
				(unsigned char *)ihandle->buffer);
                }

fw.c::  // juju backend
static int
handle_fcp_request(raw1394handle_t handle, struct address_closure *ac,
		   struct fw_cdev_event_request *request, int i)
{
[...]
	return handle->mode.fw->fcp_handler(handle,
				handle->mode.fw->devices[i].node_id, //?
				is_response, // FCP_rsp or _rq
				request->length,
				(unsigned char *) request->data);
}

But devices[i] is the device on which the FCP_REQUEST/_RESPONSE register
handler was registered, not the device that represents the node that
sent a write request to FCP_REQUEST/_RESPONSE.

Besides this bug, the same bug exists in the generic address range
mapping handler:
static int
handle_arm_request(raw1394handle_t handle, struct address_closure *ac,
		   struct fw_cdev_event_request *request, int i)
{
[...]
	rrb->request.source_nodeid = fwhandle->devices[i].node_id;

Again, devices[i] is not the sender.  It is the device behind fw.c's
default fd, fw_handle->ioctl_fd.


How to fix this:

1.  Extend the kernel ABI by Jay's ioctl or by an event that carries
that additional info.
2.  Extend libraw1394 to use this new ioctl or event.
3.  Get kernel 2.6.36 and libraw1394 2.0.6 out to the masses who plug
more than one AV/C device into the same bus.
-- 
Stefan Richter
-=====-==-=- -==- =---=
http://arcgraph.de/sr/



