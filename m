Message-ID: <46423BF1.4080308@redhat.com>
Date: Wed, 09 May 2007 17:24:01 -0400
From: =?ISO-8859-1?Q?Kristian_H=F8gsberg?= <krh@redhat.com>
MIME-Version: 1.0
Subject: Re: [PATCH 02/10] Use lib/ implementation of CRC ITU-T.
References: <11785844193341-git-send-email-krh@redhat.com>
	<11785844243307-git-send-email-krh@redhat.com>
	<46423594.1080701@s5r6.in-berlin.de>
In-Reply-To: <46423594.1080701@s5r6.in-berlin.de>
Content-Type: text/plain; charset="ISO-8859-1"; format=flowed
Content-Transfer-Encoding: quoted-printable
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Stefan Richter <stefanr@s5r6.in-berlin.de>
Cc: linux1394-devel <linux1394-devel@lists.sourceforge.net>

Stefan Richter wrote:
> Kristian H=F8gsberg wrote:
>> --- a/drivers/firewire/fw-card.c
>> +++ b/drivers/firewire/fw-card.c
> ...
>> +int fw_compute_block_crc(u32 *block)
>>  {
> ...
>> +	__be32 be32_block[256];
>> +	int i, length;
>>=20=20
> ...
>=20
> This is 1k stack usage.  Among else, fw_compute_block_crc is called by
> generate_config_rom which uses 1k stack too.  Higher up the call trace
> are then
> fw_card_add <-- pci_probe, or
> update_config_roms <-- fw_core_remove_descriptor <-- release_descriptor, =
or
> update_config_roms <-- fw_core_add_descriptor <-- fw_core_init, or
> update_config_roms <-- fw_core_add_descriptor <-- ioctl_add_descriptor.
>=20
> Could any of these entry points already have used the stack for more than
> ~1.5k?

I know, but this is always only called in process context; either on=20
insmod/rmmod or from the cdev interface.

> Honestly, I found fw-core's private CRC implementation (on CPU endian
> data) entirely OK, even if there was already another in-tree user of that
> CRC (on network endian data). Grumble.

Yeah, oh well... it's not a big deal to me.  I thought about doing a=20
crc_itu_t_be() functions, but punted on having to handle non-word-aligned d=
ata=20
and the like.

Kristian




