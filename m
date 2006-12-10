Message-ID: <457C8791.9000201@redhat.com>
Date: Sun, 10 Dec 2006 17:17:53 -0500
From: =?ISO-8859-1?Q?Kristian_H=F8gsberg?= <krh@redhat.com>
MIME-Version: 1.0
Subject: Re: [PATCH 0/3] New firewire stack
References: <20061205052229.7213.38194.stgit@dinky.boston.redhat.com>	
	<1165308400.2756.2.camel@localhost> <45758CB3.80701@redhat.com>	
	<20061205160530.GB6043@harddisk-recovery.com>	
	<20060712145650.GA4403@ucw.cz> <45798022.2090104@s5r6.in-berlin.de>
	<59ad55d30612091144s8356d7dw7c68530238ac79e7@mail.gmail.com>
	<457C042F.3040903@s5r6.in-berlin.de>
In-Reply-To: <457C042F.3040903@s5r6.in-berlin.de>
Content-Type: text/plain; charset="ISO-8859-1"; format=flowed
Content-Transfer-Encoding: quoted-printable
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Stefan Richter <stefanr@s5r6.in-berlin.de>
Cc: =?ISO-8859-1?Q?Kristian_H=F8gsberg?= <krh@bitplanet.net>, Marcel Holtmann <marcel@holtmann.org>, linux-kernel@vger.kernel.org, Pavel Machek <pavel@ucw.cz>, Erik Mouw <erik@harddisk-recovery.com>, linux1394-devel@lists.sourceforge.net

Stefan Richter wrote:
> Kristian H=F8gsberg wrote:
...
>> I'm not changing it just yet, but I'm not too attached to fw_
>> and I think that ieee1394_ will work better.  The modutil tools
>> already use ieee1394 for device_id tables.
> [...]
>=20
> Alas the length of "ieee1394_" gets in the way of readability.

It's not too bad and it's only for exported symbols:

[krh@dinky fw]$ grep EXPORT *.c | wc -l
27

and using the same prefix as the device_id struct will be nice.  When I=20
submitted the ieee1394_device_id patch I originally proposed hpsb_device_id=
,=20
but nobody knew what that meant so we went with the ieee1394_device_id we h=
ave=20
now.  Oh, and net/ieee80211 uses ieee80211 as prefix, so it wont be the=20
longest subsytem prefix :).  Plus I want to go throught the list of exporte=
d=20
symbols, some of the names can be trimmed a bit.

Having said that, using drivers/firewire and the fw_ prefix, as Marcel=20
suggests, works too.  It's what bluetooth and infiniband does, so there is=
=20
some precedence there.

...
> I would therefore prefer "fw_" or "hpsb_" over any of the other suggestio=
ns
> made here:
>   - ieee1394_ makes sense in linux/mod_devicetable.h but is too long
>     otherwise.
>   - fiwi_, frwr_, and fwire_ are artificial abbreviations which come very
>     unnatural. (fw_ is an artificial abbreviation too but is not as awkwa=
rd
>     as the others. hpsb_ is not just an abbreviation, it is an established
>     acronym of the canonical name of the bus.)

Oh, I don't know... for the longest time I didn't know what hpsb meant, and=
=20
high performance serial bus is pretty generic sounding... are we talking ab=
out=20
usb, sata, ieee1394 or rs232?  Ok, I guess rs232 is neither hp or b.  But=20
seriously, except for the current stack, I've never seen the hpsb abbreviat=
ion=20
used much.

Kristian





