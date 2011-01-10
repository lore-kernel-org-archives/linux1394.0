Date: Mon, 10 Jan 2011 16:10:14 +0100
From: Stefan Richter <stefanr@s5r6.in-berlin.de>
Subject: Re: Sending time over serial cable and firewire
Message-ID: <20110110161014.7e3014c1@stein>
In-Reply-To: <4D2B0AFE.8090400@ladisch.de>
References: <alpine.DEB.1.10.1101081743540.9876@org-pc51.fy.chalmers.se>
	<4D2B0AFE.8090400@ladisch.de>
Mime-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: quoted-printable
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Clemens Ladisch <clemens@ladisch.de>
Cc: hackers@lists.ntp.org, linux1394-devel@lists.sourceforge.net, chrony-dev@chrony.tuxfamily.org, gpsd-dev@lists.berlios.de

On Jan 10 Clemens Ladisch wrote:
> H=C3=A5kan Johansson wrote:
> > For firewire, I suspect that the unsolicited direct broadcasting on a
> > fixed isochronous channel is a bit 'impolite', perhaps there is a better
> > way?

Quoting from H=C3=A5kan's README, for the list subscribers:

    A transmitting node will simply broadcast data on channel 59,
    without any prior consent from any bus resource manager.  It is not cle=
ar to
    me how to do that, and at the same time advertise or somehow else tell
    the clients on which channel to listen for time data.  In a default
    (one-transmitter) scenario, the user should not have to provide any
    configuration information.

> You could allocate the channel and its bandwidth on the IRM (Isochronous
> Resource Manager).

Two remarks to that:

  - If it is an asynchronous transmission, no bandwidth is to be
    allocated. If it is an isochronous transmission (which would not be
    necessary and AFAICS also not beneficial for this task), the bandwidth
    needs to be the maximum usage within an isochronous cycle, not the
    average usage.

    Remark to this remark:  If you use libraw1394, asynchronous
    transmission to a channel is done with raw1394_async_stream().
    This should actually be simpler than raw1394_iso_xmit_write() because
    you don't need an isochronous context for that.
    With <linux/firewire-cdev.h>, asynchronous transmission to a channel is
    done with FW_CDEV_IOC_SEND_STREAM_PACKET.  Ditto, no context required.

  - libraw1394, which is used by ieee1394_ntpshm, has simple helper
    functions for isochronous resource allocation/ reallocation/
    deallocation. Possibly more convenient would be
    <linux/firewire-cdev.h> ioctls which allow you to delegate
    reallocation and deallocation to the kernel.

> A better way would be to send a GASP (global asynchronous stream packet)
> on channel 31, which is preallocated for such uses.  If you don't have
> the relevant IEEE standard, the GASP format is also described in
> RFC 2734, but you have to use your own OUI instead of 0x00005e.

The latter method requires that either the firewire-net kernel driver for
IPv4-over-1394 is not loaded (or at least that there was never an ifup
performed on the IPv4-over-1394 networking interface at the same bus on
which you want to run a listener), or that firewire-core is being extended
to share reception on channel 31 similarly to how it shares reception at
FCP_REQUEST/RESPONSE.

The background is that OHCI-1394 limits the kernel drivers to one DMA
context per isochronous channel, and that current firewire-core limits
highlevel drivers (regardless if implemented in kernelspace or userspace)
to one reception context per DMA context.

---

Other methods to propagate the channel number or to avoid having to use a
channel number could be:

Use IEC 61883-1 connection management registers and procedures to propagate
which isochronous channel is being used.

Define a unit directory which is located in the transmitter's
Configuration ROM and contains the channel number.  The transmitter would
have to allocate the channel before it creates the Configuration ROM.
Receivers would have to fetch and parse the Configuration ROM of all nodes
before they can listen.

Let each listener allocate a CSR in the IEEE 1212 address space.  If you
make this a fixed address in a range which is unlikely to be used by any
other protocols that might run on the bus, you can hardwire this address
into transmitter and listeners and you can use broadcast write requests
from the transmitter to this address. --- Otherwise, let each listener
expose its own CSR offset in a Configuration ROM unit directory; let the
transmitter fetch and parse all nodes' Config ROMs and use unicast write
requests to each listener.

Let the transmitter write IEC 61883-1 FCP request datagrams to the
FCP_REQUEST register on each listener or on each potential listener.
These requests need to be unicast write requests and they must not look
like AV/C requests.

However, all these methods are surely overengineered.

---

Two more remarks to H=C3=A5kan:

  - You should clarify copyright and licence in your source tarball.

  - ieee1394_ntpshm relies on atomic cycle timer reads.  This is alas
    broken on quite a lot of FireWire controllers.  Clemens fixed this
    with a workaround in firewire-ohci, and we enabled this workaround for
    more and more controllers as we got notice that they are affected.
    There is a primitive test tool called "test_cycle_time" which checks
    whether there is such a bug in a controller and the kernel does not
    work around it yet: http://user.in-berlin.de/~s5r6/linux1394/utils/
--=20
Stefan Richter
-=3D=3D=3D=3D=3D-=3D=3D-=3D=3D ---=3D -=3D-=3D-
http://arcgraph.de/sr/



