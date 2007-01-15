Date: Mon, 15 Jan 2007 23:12:37 +0100 (CET)
From: Stefan Richter <stefanr@s5r6.in-berlin.de>
Subject: Re: [PATCH 0/3] firewire: three trivial patches
In-Reply-To: <59ad55d30701151330v1cb3c23bh6d81490da6518015@mail.gmail.com>
Message-ID: <tkrat.b748f5d0a9ddeaf5@s5r6.in-berlin.de>
References: <tkrat.1c88d26f26d6a7ac@s5r6.in-berlin.de>
	<59ad55d30701151330v1cb3c23bh6d81490da6518015@mail.gmail.com>
MIME-Version: 1.0
Content-Type: TEXT/PLAIN; CHARSET=iso-8859-1; charset="iso-8859-1"
Content-Transfer-Encoding: quoted-printable
Content-Disposition: INLINE
List-Id: <linux1394-devel.lists.sourceforge.net>
To: =?iso-8859-1?Q?Kristian_H=F8gsberg?= <krh@bitplanet.net>
Cc: linux1394-devel@lists.sourceforge.net

On 15 Jan, Kristian H=F8gsberg wrote:
>> 3/3 firewire: comma after last enum item or initializer
>=20
> Oh ok, is that kernel convention?

It's not a convention; both styles can be found throughout the kernel
sources. I just find the comma-after-last-item slightly better: Less
surface for syntax errors. Here for example:

+++ linux-2.6.20-rc5/drivers/firewire/fw-device-cdev.c
@@ -612,6 +612,6 @@ const struct file_operations fw_device_o
 	.mmap		=3D fw_device_op_mmap,
=20
 #ifdef CONFIG_COMPAT
-	.compat_ioctl	=3D fw_device_op_compat_ioctl
+	.compat_ioctl	=3D fw_device_op_compat_ioctl,
 #endif
 };

It's easy to insert something after the #endif and forget to add a comma
within the #ifed/#endif. Of course the people who compile -mm with all
sorts of options for every platform on earth on a regular basis would
catch such errors immediately...

I think one or two struct initializations in Juju had this style already
anyway. But if you prefer the old style that'd be perfectly OK too.

> Fine with me, though I did notice
> there was a sysfs attribute initializer that didn't have any space
> inside the braces - since we're nitpicking, we should fix that too.

Will do.

> You can just apply these to your ieee1394 tree, I'll
> pull from that and send my bus management work once I get it merged.

OK. Then I'll throw the "- .emulated =3D 1," for fw-sbp2 into the commit
series too. (Will post patch updates here before I commit them.)
--=20
Stefan Richter
-=3D=3D=3D=3D=3D-=3D-=3D=3D=3D ---=3D -=3D=3D=3D=3D
http://arcgraph.de/sr/




