Date: Wed, 21 Aug 2013 10:06:49 +0200
From: Stefan Richter <stefanr@s5r6.in-berlin.de>
Subject: Re: Reallocation of iso resources in libraw1394
Message-ID: <20130821100649.3fc06046@stein>
In-Reply-To: <CAK6iBz-nJZz+P-TpfdpCZ-Fe1bU8LEK+x48ogBMGbSD9ibqFjw@mail.gmail.com>
References: <CAK6iBz-nJZz+P-TpfdpCZ-Fe1bU8LEK+x48ogBMGbSD9ibqFjw@mail.gmail.com>
Mime-Version: 1.0
Content-Type: text/plain; charset="US-ASCII"
Content-Transfer-Encoding: quoted-printable
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Stephan Gatzka <stephan.gatzka@gmail.com>
Cc: linux1394-devel@lists.sourceforge.net

On Aug 20 Stephan Gatzka wrote:
> I stumbled a bit over the task how to safely reallocate isochronous
> channels and bandwidth using libraw1394.
[...]
> The first question I have is will my bus_reset_handler called for every
> single bus reset event on the bus? If not, will my bus_reset_handler call=
ed
> for the last bus reset that occurred?

Despite the name, you never receive bus reset events at all, at least not
directly.  Instead you get self-ID-complete events.

>From a series of self-ID-complete events in fast succession, the kernel
reports each and every one to libraw1394.  And I am pretty sure that
libraw1394's event loop also goes through each and every self-ID-complete
event which it receives.

1394a-2000 introduced certain hardware measures against bus reset storms
especially at plug-in and plug-out.  Nevertheless, typically not every bus
reset ends with a completed self-ID-complete phase.  Some consequences:
  - The bus generation number can increase by more than 1 from one
    self-ID-complete event to another.
  - Software cannot directly observe the beginning of a bus reset.

> How can I cope with the possible race condition if a bus reset occurs whi=
le
> executing bus_reset_handler? Is there s special return value for
> raw1394_channel_modify() or raw1394_bandwidth_modify() that tells me that=
 a
> bus reset occurred while executing these functions? If so, I can just bail
> out of bus_reset_handler() and realloc the resources in the next call of
> bus_reset_handler().

I have yet to look at the code to be sure, but from what I remember, this
part and some other parts of the libraw1394 v1 and v2 API are inherently
prone to races with bus resets.

The libraw1394 v1/v2 API definition does not offer you any help here,
obviously.  Furthermore, the actual behavior probably differs depending on
whether your libraw1394--kernel pair uses the raw1394 ABI, or the
firewire-cdev ABI before introduction of
FW_CDEV_IOC_{,DE}ALLOCATE_ISO_RESOURCE_ONCE, or the firewire-cdev ABI with
the latter ioctl.

--------
BTW, when I introduced the FW_CDEV_IOC_{,DE}ALLOCATE_ISO_RESOURCE_ONCE
kernel ABI, I possibly made a mistake as I did not include a generation
argument into the ioctl, at least optionally.  Therefore a firewire-cdev
client cannot specify within which particular generation it wants to get
the resources allocated.  It merely gets to know after the fact in which
generation the resources were allocated, when it receives the
FW_CDEV_EVENT_ISO_RESOURCE_ALLOCATED event.  (There is no generation
number in struct fw_cdev_event_iso_resource either, but this event is read
in temporal sequence with FW_CDEV_EVENT_BUS_RESET events which carry this
information.)

Furthermore, FW_CDEV_EVENT_ISO_RESOURCE_ALLOCATED after
FW_CDEV_IOC_ALLOCATE_ISO_RESOURCE_ONCE tells whether allocation succeeded
or failed, but in case of failure, it does not say whether this is due to
clashing with a bus reset or due to resources being exhausted or due to
some other reason.  (In contrast, FW_CDEV_IOC_ALLOCATE_ISO_RESOURCE
does never fail due to concurrent bus reset.  It simply retries until it
could be performed >=3D 1000 ms after a bus reset but before another bus
reset.)
--=20
Stefan Richter
-=3D=3D=3D=3D=3D-=3D=3D=3D-=3D =3D--- =3D-=3D-=3D
http://arcgraph.de/sr/



