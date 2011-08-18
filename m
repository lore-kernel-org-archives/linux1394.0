MIME-Version: 1.0
Sender: ddennedy@gmail.com
In-Reply-To: <20110813174420.34d342d8@stein>
References: <1397386.z0JjEZQvmx@nano> <20110804232458.1fccc379@stein>
	<20110807152018.44efbff0@stein> <2173149.AmF7ZcCkFc@nano>
	<20110812214346.1d768c57@stein> <20110813152102.704c524d@stein>
	<20110813174420.34d342d8@stein>
Date: Wed, 17 Aug 2011 22:16:51 -0700
Message-ID: <CABBVo1npt0DGRGkVu7Rf50Jmbek4Ph25DvRqh8_S1YAi-ug+pw@mail.gmail.com>
Subject: Re: [PATCH libraw1394] redirect Config ROM reads into the kernel's
	ROM cache
From: Dan Dennedy <dan@dennedy.org>
Content-Type: text/plain; charset="ISO-8859-1"
Content-Transfer-Encoding: quoted-printable
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Stefan Richter <stefanr@s5r6.in-berlin.de>
Cc: tps <tps@netmaster.dk>, linux1394-devel@lists.sourceforge.net, =?ISO-8859-1?Q?Ren=E9_Fritz?= <rene@colorcube.de>

On Sat, Aug 13, 2011 at 8:44 AM, Stefan Richter
<stefanr@s5r6.in-berlin.de> wrote:
> The kernel already read each node's Configuration ROM and cached it.
> So let's all libraw1394 clients read from that cache instead of having
> to perform all those transactions all over again.
>
> This reduces bus traffic at application start-up and at each bus reset.
> It also makes all Configuration ROM accesses fool-proof and robust.
>
> This together with the kernel patch "firewire: core: handle ack_busy
> when fetching the Config ROM" lets me use an old Panasonic camcorder
> which requires us to keep pauses between response and request ---
> longer than librom1394's retry pause --- with dvgrab (though still
> with frequent failures of write requests to FCP_COMMAND, i.e. with lots
> of "send oops" noise in the console and occasionally having to repeat
> key-presses in interactive mode).
>
> For simplicity of implementation, only the blocking raw1394_read() is
> modified, not the nonblocking raw1394_start_read().
>
> Signed-off-by: Stefan Richter <stefanr@s5r6.in-berlin.de>

Tested and works for me.

Signed-off-by: Dan Dennedy<dan@dennedy.org>

> ---
> =A0src/fw.c | =A0 52 ++++++++++++++++++++++++++++++++++++++++++++++++++++
> =A01 files changed, 52 insertions(+), 0 deletions(-)
>
> diff --git a/src/fw.c b/src/fw.c
> index baa3e93..fc51e2f 100644
> --- a/src/fw.c
> +++ b/src/fw.c
> @@ -1310,11 +1310,63 @@ send_request_sync(raw1394handle_t handle, int tco=
de,
> =A0}
>
> =A0int
> +read_config_rom(fw_handle_t handle, nodeid_t node, nodeaddr_t addr,
> + =A0 =A0 =A0 =A0 =A0 =A0size_t length, quadlet_t *buffer)
> +{
> + =A0 =A0 =A0 struct fw_cdev_get_info get_info;
> + =A0 =A0 =A0 quadlet_t rom[256];
> + =A0 =A0 =A0 int offset, fd, i, err;
> +
> + =A0 =A0 =A0 if (node > handle->reset.root_node_id) {
> + =A0 =A0 =A0 =A0 =A0 =A0 =A0 handle->err =3D -RCODE_NO_ACK;
> + =A0 =A0 =A0 =A0 =A0 =A0 =A0 errno =3D fw_errcode_to_errno(handle->err);
> + =A0 =A0 =A0 =A0 =A0 =A0 =A0 return -1;
> + =A0 =A0 =A0 }
> +
> + =A0 =A0 =A0 i =3D handle->nodes[node & 0x3f];
> + =A0 =A0 =A0 if (i =3D=3D -1) {
> + =A0 =A0 =A0 =A0 =A0 =A0 =A0 handle->err =3D -RCODE_NO_ACK;
> + =A0 =A0 =A0 =A0 =A0 =A0 =A0 errno =3D fw_errcode_to_errno(handle->err);
> + =A0 =A0 =A0 =A0 =A0 =A0 =A0 return -1;
> + =A0 =A0 =A0 }
> +
> + =A0 =A0 =A0 if (handle->generation !=3D handle->devices[i].generation) {
> + =A0 =A0 =A0 =A0 =A0 =A0 =A0 handle->err =3D -RCODE_GENERATION;
> + =A0 =A0 =A0 =A0 =A0 =A0 =A0 errno =3D fw_errcode_to_errno(handle->err);
> + =A0 =A0 =A0 =A0 =A0 =A0 =A0 return -1;
> + =A0 =A0 =A0 }
> + =A0 =A0 =A0 fd =3D handle->devices[i].fd;
> +
> + =A0 =A0 =A0 memset(&get_info, 0, sizeof(get_info));
> + =A0 =A0 =A0 memset(&rom, =A0 =A0 =A00, sizeof(rom));
> + =A0 =A0 =A0 get_info.version =A0 =A0=3D IMPLEMENTED_CDEV_ABI_VERSION;
> + =A0 =A0 =A0 get_info.rom =A0 =A0 =A0 =A0=3D ptr_to_u64(rom);
> + =A0 =A0 =A0 get_info.rom_length =3D sizeof(rom);
> + =A0 =A0 =A0 get_info.bus_reset =A0=3D 0;
> +
> + =A0 =A0 =A0 err =3D ioctl(fd, FW_CDEV_IOC_GET_INFO, &get_info);
> + =A0 =A0 =A0 if (err)
> + =A0 =A0 =A0 =A0 =A0 =A0 =A0 return err;
> +
> + =A0 =A0 =A0 offset =3D (addr - CSR_REGISTER_BASE - CSR_CONFIG_ROM) / 4;
> + =A0 =A0 =A0 for (i =3D 0; i < length / 4; i++)
> + =A0 =A0 =A0 =A0 =A0 =A0 =A0 buffer[i] =3D cpu_to_be32(rom[offset + i]);
> +
> + =A0 =A0 =A0 return 0;
> +}
> +
> +int
> =A0fw_read(raw1394handle_t handle, nodeid_t node, nodeaddr_t addr,
> =A0 =A0 =A0 =A0 =A0 =A0 size_t length, quadlet_t *buffer)
> =A0{
> =A0 =A0 =A0 =A0int tcode;
>
> + =A0 =A0 =A0 if (addr >=3D CSR_REGISTER_BASE + CSR_CONFIG_ROM &&
> + =A0 =A0 =A0 =A0 =A0 addr + length <=3D CSR_REGISTER_BASE + CSR_CONFIG_R=
OM_END &&
> + =A0 =A0 =A0 =A0 =A0 !(addr & 3) && length > 0 && !(length & 3))
> + =A0 =A0 =A0 =A0 =A0 =A0 =A0 return read_config_rom(handle->mode.fw,
> + =A0 =A0 =A0 =A0 =A0 =A0 =A0 =A0 =A0 =A0 =A0 =A0 =A0 =A0 =A0 =A0 =A0 =A0=
 =A0node, addr, length, buffer);
> +
> =A0 =A0 =A0 =A0if (length =3D=3D 4)
> =A0 =A0 =A0 =A0 =A0 =A0 =A0 =A0tcode =3D TCODE_READ_QUADLET_REQUEST;
> =A0 =A0 =A0 =A0else
> --
> 1.7.3.4
>
>
>
> --
> Stefan Richter
> -=3D=3D=3D=3D=3D-=3D=3D-=3D=3D =3D--- -=3D=3D-=3D
> http://arcgraph.de/sr/
>

--=20
+-DRD-+



