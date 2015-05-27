References: <CAG-GW+dxopdLYQzvuyak7tk7DyGaZgurubts9SicaOLocJmnjw@mail.gmail.com>
	<551BA686.8090609@ladisch.de> <20150401203931.522b2342@kant>
Mime-Version: 1.0 (1.0)
In-Reply-To: <20150401203931.522b2342@kant>
Message-Id: <10B4B013-5C27-4DD5-8E14-CCC0D5C90373@gmail.com>
From: Ivan De Meillon <idemeillon@gmail.com>
Subject: Re: [FFADO-devel] Libraw1394
Date: Wed, 27 May 2015 10:20:01 +0200
Content-Type: text/plain; charset="us-ascii"
Content-Transfer-Encoding: quoted-printable
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Stefan Richter <stefanr@s5r6.in-berlin.de>
Cc: "ffado-devel@lists.sourceforge.net" <ffado-devel@lists.sourceforge.net>, "linux1394-devel@lists.sourceforge.net" <linux1394-devel@lists.sourceforge.net>

Hi All

I have implement the multi channel receive, and works well for a while... T=
hank you, but i get DMA pool too small errors where it says "4096KiB atomic=
 DMA coherent pool is too small"

My init:
raw1394_iso_multichannel_recv_init(rx_handle, rx_handler, 24, 1024, -1);

I have investigated and pin pointed it to the fwhandle->iso.packet_count va=
riable.
Currently i clear the fwhandle->iso.packet_count to 0 just like it is used =
in flush_recv_packets().

If i don't clear fwhandle->iso.packet_count to 0 in flush_mc_recv_packets()=
, the flush_mc_recv_packets functions only gets called 4 times (multi chann=
el offset changes 4times), there after it stops receiving any packets.

Thus if the buf_packets of init > 1, then it expects multiple flush_mc_recv=
_packets callbacks to free the buffers, but because the mc buffer are runni=
ng in circular mode with call back triggers at certain offsets, and only 1 =
packets gets freed, and the rest not, thus context_get_descriptors are bein=
g called but no where freed.

Any idees how i can free the packets?

Many thanks=20
ivan



> On 01 Apr 2015, at 8:39 PM, Stefan Richter <stefanr@s5r6.in-berlin.de> wrote:
>=20
>> On Apr 01 Clemens Ladisch wrote:
>> Ivan de Meillon wrote:
>>> I hope you guy's could possibly enlighten me as i am trying to use
>>> multichannel receive (raw1394_iso_multichannel_recv_init) via with
>>> libraw1394 (2.1.0) and the juju stack 3.10.49
>>=20
>> This is how libraw1394 2.1.0 implements it:
>>=20
>>     int fw_iso_multichannel_recv_init(fw_handle_t handle,
>>                       raw1394_iso_recv_handler_t handler,
>>                       unsigned int buf_packets,
>>                       unsigned int max_packet_size,
>>                       int irq_interval)
>>     {
>>         /* FIXME: gah */
>>         errno =3D ENOSYS;
>>         return -1;
>>     }
>>=20
>>> but i get segmentation fault when i try to execute the command
>>> raw1394_iso_recv_start.
>>=20
>> Then I guess you did not check return codes.
>>=20
>>=20
>> You have to use the kernel API directly.
>> See firewire-cdev.h.
>=20
> I have a branch in my local libraw1394 git repo which contains almost half
> of the multichannel reception code.  What's missing in there is actual
> processing of the reception buffer, as indicated by a comment.
>=20
>=20
> From: Stefan Richter <stefanr@s5r6.in-berlin.de>
> Date: Tue, 3 Aug 2010 09:36:13 +0200
> Subject: [PATCH] (unfinished) Implement multichannel reception on firewir=
e backend
>=20
> Not-yet-signed-off-by: Stefan Richter <stefanr@s5r6.in-berlin.de>
> ---
> src/fw-iso.c | 97 ++++++++++++++++++++++++++++++++++++++++++++++++++-----=
-----
> src/fw.h     |  1 +
> 2 files changed, 83 insertions(+), 15 deletions(-)
>=20
> diff --git a/src/fw-iso.c b/src/fw-iso.c
> index c942669fc8ef..37736d6386d8 100644
> --- a/src/fw-iso.c
> +++ b/src/fw-iso.c
> @@ -253,6 +253,41 @@ flush_recv_packets(raw1394handle_t handle,
>    return 0;
> }
>=20
> +#ifdef FW_CDEV_EVENT_ISO_INTERRUPT_MULTICHANNEL /* added in kernel 2.6.3=
6 */
> +static enum raw1394_iso_disposition
> +flush_mc_recv_packets(raw1394handle_t handle,
> +              struct fw_cdev_event_iso_interrupt_mc *interrupt)
> +{
> +    fw_handle_t fwhandle =3D handle->mode.fw;
> +    enum raw1394_iso_disposition d;
> +    quadlet_t header, *p, *end;
> +    unsigned int len, cycle;
> +    unsigned char channel, tag, sy;
> +
> +    d =3D RAW1394_ISO_OK;
> +
> +    /**** IMPLEMENT ME: iterate over buffer, call recv_handler ****/
> +
> +    switch (d) {
> +    case RAW1394_ISO_OK:
> +    case RAW1394_ISO_DEFER:
> +    default:
> +        break;
> +
> +    case RAW1394_ISO_ERROR:
> +        return -1;
> +
> +    case RAW1394_ISO_STOP:
> +        fw_iso_stop(fwhandle);
> +        return 0;
> +    }
> +
> +    queue_recv_packets(fwhandle);
> +
> +    return 0;
> +}
> +#endif /* defined(FW_CDEV_EVENT_ISO_INTERRUPT_MULTICHANNEL) */
> +
> int fw_iso_recv_start(fw_handle_t handle, int start_on_cycle,
>               int tag_mask, int sync)
> {
> @@ -287,14 +322,15 @@ static int handle_iso_event(raw1394handle_t handle,
>        return -1;
>=20
>    interrupt =3D (struct fw_cdev_event_iso_interrupt *) fwhandle->buffer;
> -    if (interrupt->type !=3D FW_CDEV_EVENT_ISO_INTERRUPT)
> -        return 0;
>=20
>    switch (fwhandle->iso.type) {
>    case FW_CDEV_ISO_CONTEXT_TRANSMIT:
>    {
>        int cycle;
>=20
> +        if (interrupt->type !=3D FW_CDEV_EVENT_ISO_INTERRUPT)
> +            return 0;
> +
>        fwhandle->iso.packet_count -=3D fwhandle->iso.irq_interval;
>=20
>        /* Check whether the ABI version provides iso tx timestamps. */
> @@ -320,7 +356,18 @@ static int handle_iso_event(raw1394handle_t handle,
>        return queue_xmit_packets(handle, fwhandle->iso.buf_packets, cycle=
);
>    }
>    case FW_CDEV_ISO_CONTEXT_RECEIVE:
> +        if (interrupt->type !=3D FW_CDEV_EVENT_ISO_INTERRUPT)
> +            return 0;
> +
>        return flush_recv_packets(handle, interrupt);
> +
> +#ifdef FW_CDEV_ISO_CONTEXT_RECEIVE_MULTICHANNEL /* added in kernel 2.6.3=
6 */
> +    case FW_CDEV_ISO_CONTEXT_RECEIVE_MULTICHANNEL:
> +        if (interrupt->type !=3D FW_CDEV_EVENT_ISO_INTERRUPT_MULTICHANNE=
L)
> +            return 0;
> +
> +        return flush_mc_recv_packets(handle, (void *)interrupt);
> +#endif
>    default:
>        /* Doesn't happen. */
>        return -1;
> @@ -444,6 +491,10 @@ iso_init(fw_handle_t handle, int type,
>    case FW_CDEV_ISO_CONTEXT_TRANSMIT:
>        prot =3D PROT_READ | PROT_WRITE;
>        break;
> +
> +#ifdef FW_CDEV_ISO_CONTEXT_RECEIVE_MULTICHANNEL /* added in kernel 2.6.3=
6 */
> +    case FW_CDEV_ISO_CONTEXT_RECEIVE_MULTICHANNEL:
> +#endif
>    case FW_CDEV_ISO_CONTEXT_RECEIVE:
>        prot =3D PROT_READ;
>        break;
> @@ -561,32 +612,48 @@ int fw_iso_multichannel_recv_init(fw_handle_t handl=
e,
>                       unsigned int max_packet_size,
>                       int irq_interval)
> {
> -    /* FIXME: gah */
> +#ifdef FW_CDEV_ISO_CONTEXT_RECEIVE_MULTICHANNEL /* added in kernel 2.6.3=
6 */
> +    return iso_init(handle, FW_CDEV_ISO_CONTEXT_RECEIVE_MULTICHANNEL,
> +            NULL, handler, buf_packets, max_packet_size,
> +            0, 0, irq_interval);
> +#else
>    errno =3D ENOSYS;
>    return -1;
> +#endif /* defined(FW_CDEV_ISO_CONTEXT_RECEIVE_MULTICHANNEL) */
> }
>=20
> -int fw_iso_recv_listen_channel(fw_handle_t handle,
> -                    unsigned char channel)
> +int fw_iso_recv_set_channel_mask(fw_handle_t handle, u_int64_t mask)
> {
> -    /* FIXME: multichannel */
> +#ifdef FW_CDEV_IOC_SET_ISO_CHANNELS /* added in kernel 2.6.36 */
> +    struct fw_cdev_set_iso_channels set_iso_channels;
> +    int retval;
> +
> +    set_iso_channels.channels =3D mask;
> +    set_iso_channels.handle   =3D handle->iso.kernel_handle;
> +    retval =3D ioctl(handle->iso.fd,
> +               FW_CDEV_IOC_SET_ISO_CHANNELS, &set_iso_channels);
> +    if (retval >=3D 0)
> +        handle->iso.mc_rec_channels =3D mask;
> +
> +    return retval;
> +#else
>    errno =3D ENOSYS;
>    return -1;
> +#endif /* defined(FW_CDEV_IOC_SET_ISO_CHANNELS) */
> }
>=20
> -int fw_iso_recv_unlisten_channel(fw_handle_t handle,
> -                      unsigned char channel)
> +int fw_iso_recv_listen_channel(fw_handle_t handle, unsigned char channel)
> {
> -    /* FIXME: multichannel */
> -    errno =3D ENOSYS;
> -    return -1;
> +    u_int64_t mask =3D handle->iso.mc_rec_channels | 1ULL << channel;
> +
> +    return fw_iso_recv_set_channel_mask(handle, mask);
> }
>=20
> -int fw_iso_recv_set_channel_mask(fw_handle_t handle, u_int64_t mask)
> +int fw_iso_recv_unlisten_channel(fw_handle_t handle, unsigned char chann=
el)
> {
> -    /* FIXME: multichannel */
> -    errno =3D ENOSYS;
> -    return -1;
> +    u_int64_t mask =3D handle->iso.mc_rec_channels & ~(1ULL << channel);
> +
> +    return fw_iso_recv_set_channel_mask(handle, mask);
> }
>=20
> void fw_iso_stop(fw_handle_t handle)
> diff --git a/src/fw.h b/src/fw.h
> index bc374d56960a..abb5b44ff4ec 100644
> --- a/src/fw.h
> +++ b/src/fw.h
> @@ -120,6 +120,7 @@ struct fw_handle {
>        int max_packet_size;
>        int prebuffer;
>        int start_on_cycle;
> +        u_int64_t mc_rec_channels;
>        enum raw1394_iso_dma_recv_mode recv_mode;
>        enum { ISO_STOPPED, ISO_ACTIVE } state;
>        raw1394_iso_xmit_handler_t xmit_handler;
>=20
> --=20
> Stefan Richter
> -=3D=3D=3D=3D=3D-=3D=3D=3D=3D=3D -=3D-- ----=3D
> http://arcgraph.de/sr/



