Message-ID: <ae699bf70811260754n56d1dcc1o87c9b2a2fb3f7c07@mail.gmail.com>
Date: Wed, 26 Nov 2008 16:54:57 +0100
From: "Vikas Garg" <reck.vikasgarg@gmail.com>
Subject: Re: Socket Like APIs for 1394
In-Reply-To: <492C1098.5000903@s5r6.in-berlin.de>
MIME-Version: 1.0
References: <ae699bf70811130321l71dd834cs9101c5176eda8000@mail.gmail.com>
	<20081113154123.8736.qmail@stuge.se>
	<491C6A77.7080603@s5r6.in-berlin.de>
	<491C6C1C.8040102@s5r6.in-berlin.de>
	<ae699bf70811250339s5e8b9b3cuc023b5ec520ab29a@mail.gmail.com>
	<492C1098.5000903@s5r6.in-berlin.de>
Content-Type: text/plain; charset="ISO-8859-1"
Content-Transfer-Encoding: quoted-printable
Content-Disposition: inline
List-Id: <linux1394-devel.lists.sourceforge.net>
To: linux1394-devel@lists.sourceforge.net

Thanks for detailed description. I am sorry but it was by mistake that
i did not sent my prev email on to the list.

I have tried to use sendiso and dumpiso to check isochronous
transmission between my linux machines and i see all the packets sent
by sendiso doesn't reach dumpiso. I have tried different pay loads and
transmission speed, but the results are always the same. I must need
to provide  guaranteed data delivery with latency less than 20ms for
~300KB/100ms data because it's an automation application using
profibus.

And the another point which i am still trying to understand is how can
i manage multiple connections between two nodes. So i was looking for
some sort of management protocol like sbp2 login ORB's mechanism.

Kind Regards

On Tue, Nov 25, 2008 at 3:50 PM, Stefan Richter
<stefanr@s5r6.in-berlin.de> wrote:
> Vikas Garg wrote via personal mail:
>> Thanks Mr Stefan.
>>
>> My application is to transfer ~300KB of data every 100 ms  between two
>> applications running of two linux machines. I do not want to use IP
>> over 1394  because i have faced blocking issues with TCP stack which
>> causes too much latency sometime and which causes my application out
>> of sync. And that is the reason i decided to explore IEEE1394.
>
> I'd rather keep such discussions on the list.
>
> As you certainly have already read elsewhere, IEEE 1394 offers two modes
> of transmission.  (Actually some more, but these aren't relevant here.)
>
>
> 1. Asynchronous transactions:
>
> They are sent when the bus is available.  Hardware and system software
> makes a best effort for successful transmissions, including some
> automatic retries in case of temporarily busy nodes.  On the other hand,
> you have got no bandwidth guarantees and only loosely bound latency.
>
> Asynchronous transactions typically consist of a request and a response.
> There are a few different types of asynchronous transactions; the ones
> that are used to transmit data are read transactions and write
> transactions.  In a read transaction, the response carries data payload.
> In a write transaction, the request carries data payload.
>
> Asynchronous transactions are addressed to a IEEE 1212/ IEEE 1394 bus
> address consisting of bus ID (not relevant as long as no IEEE 1394.1
> bridges are present), phy ID (denoting the targeted node), and a 24 bits
> wide address within the node address space.  I.e. asynchronous
> transactions are point-to-point transmissions.
>
> The maximum size of payload transmitted with a single request packet or
> response packet depends on
>  - the connection speed (e.g. 2048 bytes at S400),
>  - implementation limits of the link layer hardware of the two nodes
>    (e.g. same as speed-dependend limit with all PCI and PCIe
>    controllers, but not more than 1024 bytes with may CardBus
>    controllers).
>
>
> 2. Isochronous transactions (a.k.a. isochronous streams):
>
> These are sent in regular intervals, called isochronous cycle.  This
> cycle has a 125=B5s period (plus/minus minimal jitter).  That way, there
> is a bandwidth guarantee and a bound latency.  On the other hand,
> success of transmission cannot be guaranteed if the sender or the
> listener(s) have difficulties to supply or receive the data in time.
>
> Isochronous transactions consist of stream packets which are addressed
> to an isochronous channel.  Several channels are available; higher-level
> protocols have rules how to negotiate a channel number.  There may only
> be 1 talker per channel but 0...many listeners per channel.
>
> The maximum size of payload transmitted with a single isochronous packet
> depends on the transmission speed, e.g. 4096 bytes at S400.  So, 4096
> bytes every 125=B5s means 31.25 MByte/s guaranteed data rate as the
> maximum for one isochronous channel on FireWire 400.  (There is an
> implementation issue in the ieee1394 driver stack which prevents
> software to use the full 4096 bytes limit; these drivers require that
> payload and headers fit into 4096 bytes.)
>
>
> So, which one of the two modes would be best for you?
>
> Either of the two transmission modes are fine for your purpose.  The
> isochronous mode would be the obvious choice given that you want regular
> transmissions with low latency; but the asynchronous mode would work for
> you too because latency of the bus and the drivers is fairly low and you
> certainly won't have other traffic on your FireWire connection which
> would cut into the available bandwidth.
>
> To transmit and receive in userspace applications, you would probably
> use libraw1394 (on top of the stack of raw1394 + ieee1394 + ohci1394, or
> on top of the newer stack of firewire-core + firewire-ohci).
>
> Libraw1394 offers separate APIs for
>  - asynchronous requests (synchronously: raw1394_read and
>    raw1394_write; asynchronously with an event loop and callbacks:
>    raw1394_start_read and raw1394_start_write),
>  - asynchronous responses (with an event loop and callbacks: the
>    various _arm_ functions; a.r.m. means address range mapping, i.e.
>    the mapping of IEEE 1212/ IEEE 1394 bus addresses to response
>    handlers and buffers of libraw1394 or of your application program),
>  - isochronous streams (the various _iso_ functions).
> See e.g. http://www.linux1394.org/doc/libraw1394/.
>
>
>> Can i use SBP2 for transferring data between my applications or this
>> protocol was mainly designed for P2P operations of disks?
>>
>> I am studying endpoint code (which seems to be very well written but
>> without description). Is there any example of requester also?
>>
>>
>> Kind Regards
>> Vikas
>
> SBP-2 would be far too complex for your purpose.  Besides, there are no
> bandwidth guarantees and no latency bounds in SBP-2.  SBP-2's purpose is
> to transport commands, data, and status in a manner which is useful to
> SCSI, and SBP-2 is in fact practically only used for SCSI (over FireWire).
>
> I mentioned SBP-2 mostly as an example of a protocol which is built on
> top of the IEEE 1394 asynchronous protocol, and Endpoint as an SBP-2
> target implementation as an example of a libraw1394 client program which
> uses the quite simple asynchronous requester API of libraw1394 and the
> more complex asynchronous responder API of libraw1394.
>
> Another higher-level protocol which I mentioned before is FCP.  This too
> is built on top IEEE 1394 asynchronous transactions.  FCP transmissions
> consist of FCP transactions =3D FCP request + FCP response.  An FCP
> request is an IEEE 1394 write transaction with up to 512 bytes data to
> an IEEE 1212/ IEEE 1394 address range which is specially reserved for
> FCP requests.  Ditto, an FCP response is an IEEE 1394 write transaction
> with up to 512 bytes data to an address range reserved for FCP responses.
>
> Libraw1394 has a special API to receive FCP requests and responses. This
> API again uses and event loop and callback mechanism.  Libraw1394 does
> not have a special API to /send/ FCP requests and responses because the
> generic asynchronous transmission API is sufficient for sending FCP.
>
> You could look at the program testlibraw in the libraw1394 source
> distribution as a compact example how the asynchronous APIS (including
> the FCP API) can be used.  And sendiso and dumpiso at the same place are
> minimal examples for isochronous transmission and reception via libraw139=
4.
> --
> Stefan Richter
> -=3D=3D=3D=3D=3D-=3D=3D--- =3D-=3D=3D =3D=3D--=3D
> http://arcgraph.de/sr/
>



