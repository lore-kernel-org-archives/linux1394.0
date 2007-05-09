Message-ID: <46423AEC.6040009@redhat.com>
Date: Wed, 09 May 2007 17:19:40 -0400
From: =?ISO-8859-1?Q?Kristian_H=F8gsberg?= <krh@redhat.com>
MIME-Version: 1.0
Subject: Re: [PATCH 10/10] Provide module aliase for backwards compatibility.
References: <11785844193341-git-send-email-krh@redhat.com>
	<11785844243307-git-send-email-krh@redhat.com>
	<11785844252147-git-send-email-krh@redhat.com>
	<11785844253359-git-send-email-krh@redhat.com>
	<1178584426258-git-send-email-krh@redhat.com>
	<11785844273627-git-send-email-krh@redhat.com>
	<1178584427321-git-send-email-krh@redhat.com>
	<11785844281912-git-send-email-krh@redhat.com>
	<11785844292389-git-send-email-krh@redhat.com>
	<11785844291987-git-send-email-krh@redhat.com>
	<46422CF3.9070101@s5r6.in-berlin.de>
In-Reply-To: <46422CF3.9070101@s5r6.in-berlin.de>
Content-Type: text/plain; charset="ISO-8859-1"; format=flowed
Content-Transfer-Encoding: quoted-printable
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Stefan Richter <stefanr@s5r6.in-berlin.de>
Cc: linux1394-devel <linux1394-devel@lists.sourceforge.net>, Olaf Hering <olh@suse.de>

Stefan Richter wrote:
> Kristian H=F8gsberg wrote:
>> This lets existing mkinitrd scripts pick up the new storage and ohci
>> drivers without any changes.
>=20
> Are you sure?

> # modinfo fw-core fw-ohci fw-sbp2
>=20
> filename:       /lib/modules/2.6.21.1/kernel/drivers/firewire/fw-core.ko
> author:         Kristian Hoegsberg <krh@bitplanet.net>
> description:    Core IEEE1394 transaction logic
> license:        GPL
> vermagic:       2.6.21.1 SMP preempt mod_unload CORE2 4KSTACKS
> depends:        crc-itu-t

The module alias statements are dependent on the old stack not being enable=
d -=20
did you enable both stacks?

Kristian





