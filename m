From: Jarod Wilson <jwilson@redhat.com>
Subject: Re: [patch] firewire: Try #2.1: add support for ISO resource
	management
Date: Fri, 6 Jun 2008 21:24:50 -0400
References: <200806061245.21292.jwilson@redhat.com>
In-Reply-To: <200806061245.21292.jwilson@redhat.com>
MIME-Version: 1.0
Message-Id: <200806062124.50695.jwilson@redhat.com>
Content-Type: text/plain; charset="iso-8859-1"
Content-Transfer-Encoding: quoted-printable
Content-Disposition: inline
List-Id: <linux1394-devel.lists.sourceforge.net>
To: linux1394-devel@lists.sourceforge.net
Cc: Jay Fenlason <fenlason@redhat.com>, Pete Zaitcev <zaitcev@redhat.com>

Trying to avoid any duplication with what Stefan wrote, he knows this stuff=
 way better than me...

Stefan Richter wrote:

> > +/*
> > + =A0 These must not overlap the FW_IRM_* macros
>
> "IRM" usually means Isochronous Resource Manager. =A0I would avoid this
> acronym in the client code, unless it actually refers to the IRManager.

Yeah, that's a bit confusing. Perhaps switch to Iso Resource Allocator or A=
rbitrator or Governor=20
or ... Thingy? ;)


Jay Fenlason wrote, and Jarod rediffed in git with cleanups:
> + * Most of the elements of this structure aren't used most of the time.
> + * This is a side-effect of using the same structure and callback for th=
ree
> + * different purposes.  But it does make the code smaller, and somewhat =
easier
> + * to read.  I think.=20=20

This has already been said, but I think this is first and foremost in the e=
ntire review: the code=20
really needs to be broken up into a series of smaller functions with distin=
ct purposes, which would=20
make it far more readable.

> +static void
> +broadcast_worker(struct fw_card *card, int rcode, void *payload,
> +		 size_t length, void *data)
> +{
> +	struct irm_thingy *a =3D data;
> +	u32 lout;
> +
> +	switch (a->do_what) {
> +
> +	case BCAST_ALLOC_CHANNEL:
> +		if (rcode !=3D RCODE_COMPLETE || length !=3D 4) {

Would be good to know what is special about length =3D=3D 4. Offhand, I can=
 guess, but don't know for=20
sure. The value seems to get used often enough, probably worth making it a =
#define somewhere with a=20
descriptive name.

>  static void
> -queue_bus_reset_event(struct client *client)
> +irm_lock_worker(struct fw_card *card, int rcode, void *payload,
> +		  size_t length, void *data)
> +{

Holy wow, nearly 400 lines for this function alone... :)

> +	struct irm_thingy *a =3D data;
> +	struct client *client =3D a->client;
> +	u32 lout;
> +	u32 lin;
> +	u32 ld1;
> +	u64 offset;
> +	u64 chans;

I can deduce what offset and chans are, but even after skimming through the=
 code, I still don't=20
really have a clue exactly what lout, lin and ld1 are...

> +		case AUTO_FREE_CHANS_HI:
> +		case AUTO_FREE_CHANS_LO:
> +		case AUTO_FREE_BW:
> +			goto complete_and_ret;
> +
> +		default:
> +			BUG();
> +		}
> +	}
> +	lout =3D be32_to_cpu(lout);

Byte-swapping a variable mid-function is rather unsettling...

> +	case FW_IRM_FREE_BANDWIDTH:
> +		if (lout + a->data > MAXIMUM_BANDWIDTH) {
> +			fw_notify("freeing more than max bandwidth\n");
> +			ld1 =3D MAXIMUM_BANDWIDTH;

Can this actually happen? Or are we just expecting userspace to do stupid t=
hings, and doing what we=20
think is the right thing with just a simple notice spit out?

Actually, I'm also curious as to the origin of the 4915 number defined for =
MAXIMUM_BANDWIDTH... Is=20
that in a spec somewhere? Can't recall seeing it, but I've been distracted =
by other stuff lately...

> +	if (client->rabr_channels & HIGH_CHANNELS) {
> +		a =3D kzalloc(sizeof(*a), GFP_ATOMIC);
> +		if (a =3D=3D NULL) {
> +			fw_notify("Out of memory reallocing high channels\n");
> +			send_resource_status(client,
> +				FW_CDEV_EVENT_RESOURCE_LOST,
> +				client->rabr_bandwidth, client->rabr_channels);
> +			client->foc_channels =3D 0;
> +			client->rabr_channels =3D 0;
> +			client->foc_bandwidth =3D 0;
> +			client->rabr_bandwidth =3D 0;
> +			return;
> +		}

Would it make sense for this function to be altered to return an int, so we=
 can pass back -ENOMEM=20
here and let the caller do the status notification and clean-up?


> +	case FW_IRM_ALLOCATE_CHANNELS:
> +		if (a->data =3D=3D 0)
> +			goto invalid;
> +		a->tmpval =3D cpu_to_be32(U32_MAX);
> +		irm_lock_worker(card, RCODE_DUMMY, &a->tmpval, 4, a);
> +		goto wait_now;
> +
> +	case FW_IRM_FREE_CHANNELS:
> +		if (a->data =3D=3D 0)
> +			goto invalid;
> +		a->tmpval =3D cpu_to_be32(0U);
> +		irm_lock_worker(card, RCODE_DUMMY, &a->tmpval, 4, a);
> +		goto wait_now;

Seems RCODE_DUMMY is the keyword for "irm_lock_worker isn't a callback in t=
his case"... Its also=20
what causes a massive if clause to be skipped in irm_lock_worker. Definitel=
y a place to split off=20
from the callback.

> +		i_request->data =3D (i_request->flags &
> +				   FW_IRM_REALLOC_AFTER_RESET) ?
> +				  client->rabr_channels : client->foc_channels;
> +		i_request->flags =3D 0;
> +		retval =3D 0;
> +		goto done;
> +
> +	case FW_IRM_GET_ALLOCATED_BANDWIDTH:
> +		if (i_request->flags & ~FW_IRM_REALLOC_AFTER_RESET)
> +			goto invalid;
> +
> +		i_request->data =3D (i_request->flags &
> +				   FW_IRM_REALLOC_AFTER_RESET) ?
> +				  client->rabr_bandwidth :
> +				  client->foc_bandwidth;

Personally, not a fan of the "x ? y : z" construct unless it can be kept on=
 a single line and its=20
blatantly obvious what the actual parameters are.

> @@ -147,15 +149,43 @@ struct fw_cdev_event_iso_interrupt {
>  };
>
>  /**
> + * struct fw_cdev_event_resource status - Sent when resources have
> attempted + * to be reallocated after a bus reset event.
> + * @closure:	See &fw_cdev_event_common;
> + *		the same as the bus reset closure set by a previous
> + *		%FW_CDEV_GET_INFO ioctl
> + * @type:	See &fw_cdev_event_common; either %FW_CDEV_EVENT_RESOURCE_LOST
> + *		or FW_CDEV_EVENT_RESOURCE_REALLOCATED
> + * @bandwidth:	If nonzero, the amount of bandwidth either reallocated or
> lost + * @channels:	If nonzero, a bitmask of the channels that were either
> + *		reallocated or lost
> + *
> + * This event is sent when the device has either successfully reallocated
> + * resources after a bus reset event, or when the device has stopped
> trying + * to reallocate them.
> + */
> +struct fw_cdev_event_resource_status {
> +	__u64 closure;
> +	__u32 type;
> +	__u32 bandwidth;
> +	__u64 channels;
> +};

Most of the other structs in the code use u32/u64, any particular reason fo=
r the __ variants?

> @@ -474,4 +508,132 @@ struct fw_cdev_get_cycle_timer {
>  	__u32 cycle_timer;
>  };
>
> +/*
> + * The following bits may be set on the flags variable of channel and ba=
ndwidth
> + * allocation requests.=20
> + *
> + * If FW_IRM_REALLOC_AFTER_RESET is set, the kernel
> + * will attempt to automatically reallocate the resource after a bus res=
et,
> + * and will send FW_CDEV_EVENT_RESOURCE_{LOST,REALLOCATED} events to show
> + * whether it succeeded or failed.=20
> + * if FW_IRM_KEEP_ALLOCATED is set, the kernel will not attempt to
> + * automatically free the resource when the device node is closed.  You
> + * should set this flag if the resource is going to be used by an extern=
al
> + * device (like a camera) that will continue to use the resource even if=
 the
> + * application or host computer crashes.=20
> + */
> +#define FW_IRM_REALLOC_AFTER_RESET	0x01
> +#define FW_IRM_KEEP_ALLOCATED		0x02

Going to refrain from comment on any of this, userspace API isn't really my=
 cup of tea... My only=20
thought off the top of my head is that bitmaps are a pain in the ass to wor=
k with, and I like a=20
nice straight-forward bool, but this is probably more efficient w/so many d=
ifferent options...

HTH, and I don't sound like a complete boob... :) Whew, that was long!

--=20
Jarod Wilson
jwilson@redhat.com



