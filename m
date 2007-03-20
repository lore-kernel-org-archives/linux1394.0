Message-ID: <59ad55d30703200730m128769f6q139a505db40a3681@mail.gmail.com>
Date: Tue, 20 Mar 2007 10:30:11 -0400
From: "=?UTF-8?Q?Kristian_H=C3=B8gsberg?=" <krh@bitplanet.net>
Sender: hoegsberg@gmail.com
Subject: Re: more endianess annotations? (was Re: 1394 nasties on x86_64)
In-Reply-To: <45FF8DE2.5080601@s5r6.in-berlin.de>
MIME-Version: 1.0
References: <20070319164509.0effdc8f.akpm@linux-foundation.org>
	<45FF8DE2.5080601@s5r6.in-berlin.de>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
Content-Disposition: inline
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Stefan Richter <stefanr@s5r6.in-berlin.de>
Cc: linux1394-devel@lists.sourceforge.net

On 3/20/07, Stefan Richter <stefanr@s5r6.in-berlin.de> wrote:
> Andrew Morton wrote:
> > drivers/firewire/fw-device.c: In function 'show_rom_index_attribute':
> > drivers/firewire/fw-device.c:241: warning: format '%d' expects type 'int', but argument 4 has type 'long int'
> > drivers/firewire/fw-device.c:241: warning: format '%d' expects type 'int', but argument 4 has type 'long int'
> ...
> > drivers/firewire/fw-device-cdev.c: In function 'ioctl_get_info':
> > drivers/firewire/fw-device-cdev.c:277: warning: comparison of distinct pointer types lacks a cast
>
> Kristian,
>
> while looking at this I wondered about the endianess of these:
>
> struct fw_unit {
>         struct device device;
>         u32 *directory;
> };
>
> struct fw_csr_iterator {
>         u32 *p;
>         u32 *end;
> };
>
> Aren't they pointing to storage hanging off fw_device.config_rom?
>
> struct fw_device {
> ...
>         __be32 *config_rom;
> ...
> };

Yup.  The __be32 type in struct fw_device is wrong as we byteswap the
quadlets as they come in in fw-device:complete_transaction.  It should
just be u32.

thanks,
Kristian



