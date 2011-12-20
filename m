MIME-Version: 1.0
Sender: cfkarsten@gmail.com
In-Reply-To: <20111220213120.5e275f10@stein>
References: <20111220213017.75ff380c@stein> <20111220213120.5e275f10@stein>
From: Carl Karsten <carl@personnelware.com>
Date: Tue, 20 Dec 2011 14:58:56 -0600
Message-ID: <CADmzSSjfFgrAroh8jZfC-q0dNuDgsyoNcUfTik6gBx75zrngFw@mail.gmail.com>
Subject: Re: [PATCH 1/3] firewire: do not expose globally unique IDs in the
	kernel log
Content-Type: text/plain; charset="ISO-8859-1"
Content-Transfer-Encoding: quoted-printable
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Stefan Richter <stefanr@s5r6.in-berlin.de>
Cc: linux1394-devel@lists.sourceforge.net, linux-kernel@vger.kernel.org

grumble.

I use those guids like so:

plug in dv cam, dmesg, cut guid to clipboard, run:
dvgrab -guid (paste)

It also kinda helps me keep track of what devices are misbehaving, but
this alone isn't very important.

Any chance of making this configurable?


On Tue, Dec 20, 2011 at 2:31 PM, Stefan Richter
<stefanr@s5r6.in-berlin.de> wrote:
> Printing worldwide unique IDs in the kernel log is questionable from a
> privacy point of view. =A0Some people edit such IDs out of the log before
> they post bug reports. =A0Make life easier for them and do not log GUIDs
> anymore. =A0For local debugging, GUIDs are still available during the
> lifetime of a device in /sys/bus/firewire/devices/fw*/guid.
>
> Instead, log the vendor-unique part of the device ID (the OUI) in
> firewire-core and bus IDs in firewire-net.
>
> Signed-off-by: Stefan Richter <stefanr@s5r6.in-berlin.de>
> ---
> =A0drivers/firewire/core-device.c | =A0 =A08 ++++----
> =A0drivers/firewire/net.c =A0 =A0 =A0 =A0 | =A0 =A08 ++++----
> =A02 files changed, 8 insertions(+), 8 deletions(-)
>
> Index: b/drivers/firewire/core-device.c
> =3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=
=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=
=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D
> --- a/drivers/firewire/core-device.c
> +++ b/drivers/firewire/core-device.c
> @@ -1036,16 +1036,16 @@ static void fw_device_init(struct work_s
> =A0 =A0 =A0 =A0 =A0 =A0 =A0 =A0fw_schedule_device_work(device, SHUTDOWN_D=
ELAY);
> =A0 =A0 =A0 =A0} else {
> =A0 =A0 =A0 =A0 =A0 =A0 =A0 =A0if (device->config_rom_retries)
> - =A0 =A0 =A0 =A0 =A0 =A0 =A0 =A0 =A0 =A0 =A0 fw_notify("created device %=
s: GUID %08x%08x, S%d00, "
> + =A0 =A0 =A0 =A0 =A0 =A0 =A0 =A0 =A0 =A0 =A0 fw_notify("created device %=
s: OUI %06x, S%d00, "
> =A0 =A0 =A0 =A0 =A0 =A0 =A0 =A0 =A0 =A0 =A0 =A0 =A0 =A0 =A0 =A0 =A0"%d co=
nfig ROM retries\n",
> =A0 =A0 =A0 =A0 =A0 =A0 =A0 =A0 =A0 =A0 =A0 =A0 =A0 =A0 =A0 =A0 =A0dev_na=
me(&device->device),
> - =A0 =A0 =A0 =A0 =A0 =A0 =A0 =A0 =A0 =A0 =A0 =A0 =A0 =A0 =A0 =A0 device-=
>config_rom[3], device->config_rom[4],
> + =A0 =A0 =A0 =A0 =A0 =A0 =A0 =A0 =A0 =A0 =A0 =A0 =A0 =A0 =A0 =A0 device-=
>config_rom[3] >> 8,
> =A0 =A0 =A0 =A0 =A0 =A0 =A0 =A0 =A0 =A0 =A0 =A0 =A0 =A0 =A0 =A0 =A01 << d=
evice->max_speed,
> =A0 =A0 =A0 =A0 =A0 =A0 =A0 =A0 =A0 =A0 =A0 =A0 =A0 =A0 =A0 =A0 =A0device=
->config_rom_retries);
> =A0 =A0 =A0 =A0 =A0 =A0 =A0 =A0else
> - =A0 =A0 =A0 =A0 =A0 =A0 =A0 =A0 =A0 =A0 =A0 fw_notify("created device %=
s: GUID %08x%08x, S%d00\n",
> + =A0 =A0 =A0 =A0 =A0 =A0 =A0 =A0 =A0 =A0 =A0 fw_notify("created device %=
s: OUI %06x, S%d00\n",
> =A0 =A0 =A0 =A0 =A0 =A0 =A0 =A0 =A0 =A0 =A0 =A0 =A0 =A0 =A0 =A0 =A0dev_na=
me(&device->device),
> - =A0 =A0 =A0 =A0 =A0 =A0 =A0 =A0 =A0 =A0 =A0 =A0 =A0 =A0 =A0 =A0 device-=
>config_rom[3], device->config_rom[4],
> + =A0 =A0 =A0 =A0 =A0 =A0 =A0 =A0 =A0 =A0 =A0 =A0 =A0 =A0 =A0 =A0 device-=
>config_rom[3] >> 8,
> =A0 =A0 =A0 =A0 =A0 =A0 =A0 =A0 =A0 =A0 =A0 =A0 =A0 =A0 =A0 =A0 =A01 << d=
evice->max_speed);
> =A0 =A0 =A0 =A0 =A0 =A0 =A0 =A0device->config_rom_retries =3D 0;
>
> Index: b/drivers/firewire/net.c
> =3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=
=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=
=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D
> --- a/drivers/firewire/net.c
> +++ b/drivers/firewire/net.c
> @@ -574,8 +574,8 @@ static int fwnet_finish_incoming_packet(
> =A0 =A0 =A0 =A0 =A0 =A0 =A0 =A0spin_unlock_irqrestore(&dev->lock, flags);
>
> =A0 =A0 =A0 =A0 =A0 =A0 =A0 =A0if (!peer) {
> - =A0 =A0 =A0 =A0 =A0 =A0 =A0 =A0 =A0 =A0 =A0 fw_notify("No peer for ARP =
packet from %016llx\n",
> - =A0 =A0 =A0 =A0 =A0 =A0 =A0 =A0 =A0 =A0 =A0 =A0 =A0 =A0 =A0 =A0 (unsign=
ed long long)peer_guid);
> + =A0 =A0 =A0 =A0 =A0 =A0 =A0 =A0 =A0 =A0 =A0 fw_notify("No peer for ARP =
packet from %04x\n",
> + =A0 =A0 =A0 =A0 =A0 =A0 =A0 =A0 =A0 =A0 =A0 =A0 =A0 =A0 =A0 =A0 source_=
node_id);
> =A0 =A0 =A0 =A0 =A0 =A0 =A0 =A0 =A0 =A0 =A0 =A0goto no_peer;
> =A0 =A0 =A0 =A0 =A0 =A0 =A0 =A0}
>
> @@ -1545,8 +1545,8 @@ static int fwnet_probe(struct device *_d
> =A0 =A0 =A0 =A0}
>
> =A0 =A0 =A0 =A0list_add_tail(&dev->dev_link, &fwnet_device_list);
> - =A0 =A0 =A0 fw_notify("%s: IPv4 over FireWire on device %016llx\n",
> - =A0 =A0 =A0 =A0 =A0 =A0 =A0 =A0 net->name, (unsigned long long)card->gu=
id);
> + =A0 =A0 =A0 fw_notify("%s: IPv4 over FireWire on card %d device %s\n",
> + =A0 =A0 =A0 =A0 =A0 =A0 =A0 =A0 net->name, card->index, dev_name(card->=
device));
> =A0have_dev:
> =A0 =A0 =A0 =A0ret =3D fwnet_add_peer(dev, unit, device);
> =A0 =A0 =A0 =A0if (ret && allocated_netdev) {
>
> --
> Stefan Richter
> -=3D=3D=3D=3D=3D-=3D=3D-=3D=3D =3D=3D-- =3D-=3D--
> http://arcgraph.de/sr/



--=20
Carl K



