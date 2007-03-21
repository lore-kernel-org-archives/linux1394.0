Message-ID: <4600FBC4.3060404@s5r6.in-berlin.de>
Date: Wed, 21 Mar 2007 10:32:52 +0100
From: Stefan Richter <stefanr@s5r6.in-berlin.de>
MIME-Version: 1.0
Subject: Re: [PATCH 1/3] Make use of struct device_type.
References: <11744387151719-git-send-email-krh@redhat.com>
In-Reply-To: <11744387151719-git-send-email-krh@redhat.com>
Content-Type: text/plain; charset=ISO-8859-1
Content-Transfer-Encoding: 8bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: =?ISO-8859-1?Q?Kristian_H=F8gsberg?= <krh@redhat.com>
Cc: linux1394-devel <linux1394-devel@lists.sourceforge.net>

Kristian Høgsberg wrote:
...
> -show_config_rom_attribute(struct device *dev,
> -			  struct device_attribute *attr, char *buf)
...
> -	memcpy(buf, device->config_rom, device->config_rom_length * 4);
...
> +config_rom_show(struct device *dev,
> +		struct device_attribute *attr, char *buf)
...
> +	memcpy(buf, device->config_rom, device->config_rom_length * 4);
...

A loosely related note:

You are obviously protecting against buffer overflow here and perhaps
against other mishaps elsewhere by guaranteeing config_rom_length <=
256.  This pointed me to the ROM reading loop in read_bus_info_block()
[wrong name for what it does, isn't it?]:

...
		key = stack[--sp];
		i = key & 0xffffff;
		if (i >= ARRAY_SIZE(rom))
			/* The reference points outside the standard
			 * config rom area, something's fishy. */
			return -1;
...

What about Extended_ROM entries?  It's type 0x2 (leaf) and key_ID 0x1b =
key 0x9b, see IEEE 1212 clause 7.7.18.  Their leaf offset points outside
of the configuration ROM area.

What's the better strategy here (short of full Extended_ROM support) ---
failing to read the ROM entirely or just skipping Extended_ROM entries?
-- 
Stefan Richter
-=====-=-=== --== =-=-=
http://arcgraph.de/sr/





