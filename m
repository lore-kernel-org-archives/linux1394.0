MIME-Version: 1.0
Sender: hoegsberg@gmail.com
In-Reply-To: <tkrat.447a38c0ad4dc6d9@s5r6.in-berlin.de>
References: <20100405192651.GA20312@redhat.com>
	<x2ma7f4d8771004052207m50ca8695ud34432ebbc84bcab@mail.gmail.com>
	<z2g59ad55d31004081307w2211434as3a3889a256f3ce4@mail.gmail.com>
	<tkrat.447a38c0ad4dc6d9@s5r6.in-berlin.de>
Date: Mon, 12 Apr 2010 17:50:06 -0400
Message-ID: <u2j59ad55d31004121450ra0d5aefbp274448ba12b6196a@mail.gmail.com>
Subject: Re: [PATCH] firewire: cdev: change license of exported header files 
	to MIT license
From: =?UTF-8?Q?Kristian_H=C3=B8gsberg?= <krh@bitplanet.net>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Stefan Richter <stefanr@s5r6.in-berlin.de>
Cc: David Moore <david.moore@gmail.com>, linux1394-devel@lists.sourceforge.net, Jay Fenlason <fenlason@redhat.com>, linux-kernel@vger.kernel.org

On Sun, Apr 11, 2010 at 5:52 AM, Stefan Richter
<stefanr@s5r6.in-berlin.de> wrote:
> Among else, this allows projects like libdc1394 to carry copies of the
> ABI related header files without them or distributors having to worry
> about effects on the project's overall license terms. =C2=A0Switch to MIT
> license as suggested by Kristian. =C2=A0Also update the year in the
> copyright statement according to source history.
>
> Cc: Kristian H=C3=B8gsberg <krh@bitplanet.net>
> Cc: Jay Fenlason <fenlason@redhat.com>
> Cc: Clemens Ladisch <clemens@ladisch.de>
> Signed-off-by: Stefan Richter <stefanr@s5r6.in-berlin.de>

And you can add my

Signed-off-by: Kristian H=C3=B8gsberg <krh@bitplanet.net>

thanks,
Kristian

> ---
> as discussed on libdc1394-devel, plus added license statement in
> firewire-constants.h and copyright datum update
>
> =C2=A0include/linux/firewire-cdev.h =C2=A0 =C2=A0 =C2=A0| =C2=A0 33 +++++=
++++++++++++------------
> =C2=A0include/linux/firewire-constants.h | =C2=A0 29 ++++++++++++++++++++=
+++--
> =C2=A02 files changed, 46 insertions(+), 16 deletions(-)
>
> Index: b/include/linux/firewire-cdev.h
> =3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=
=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=
=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D
> --- a/include/linux/firewire-cdev.h
> +++ b/include/linux/firewire-cdev.h
> @@ -1,21 +1,26 @@
> =C2=A0/*
> =C2=A0* Char device interface.
> =C2=A0*
> - * Copyright (C) 2005-2006 =C2=A0Kristian Hoegsberg <krh@bitplanet.net>
> + * Copyright (C) 2005-2007 =C2=A0Kristian Hoegsberg <krh@bitplanet.net>
> =C2=A0*
> - * This program is free software; you can redistribute it and/or modify
> - * it under the terms of the GNU General Public License as published by
> - * the Free Software Foundation; either version 2 of the License, or
> - * (at your option) any later version.
> - *
> - * This program is distributed in the hope that it will be useful,
> - * but WITHOUT ANY WARRANTY; without even the implied warranty of
> - * MERCHANTABILITY or FITNESS FOR A PARTICULAR PURPOSE. =C2=A0See the
> - * GNU General Public License for more details.
> - *
> - * You should have received a copy of the GNU General Public License
> - * along with this program; if not, write to the Free Software Foundatio=
n,
> - * Inc., 59 Temple Place - Suite 330, Boston, MA 02111-1307, USA.
> + * Permission is hereby granted, free of charge, to any person obtaining=
 a
> + * copy of this software and associated documentation files (the "Softwa=
re"),
> + * to deal in the Software without restriction, including without limita=
tion
> + * the rights to use, copy, modify, merge, publish, distribute, sublicen=
se,
> + * and/or sell copies of the Software, and to permit persons to whom the
> + * Software is furnished to do so, subject to the following conditions:
> + *
> + * The above copyright notice and this permission notice (including the =
next
> + * paragraph) shall be included in all copies or substantial portions of=
 the
> + * Software.
> + *
> + * THE SOFTWARE IS PROVIDED "AS IS", WITHOUT WARRANTY OF ANY KIND, EXPRE=
SS OR
> + * IMPLIED, INCLUDING BUT NOT LIMITED TO THE WARRANTIES OF MERCHANTABILI=
TY,
> + * FITNESS FOR A PARTICULAR PURPOSE AND NONINFRINGEMENT. =C2=A0IN NO EVE=
NT SHALL
> + * PRECISION INSIGHT AND/OR ITS SUPPLIERS BE LIABLE FOR ANY CLAIM, DAMAG=
ES OR
> + * OTHER LIABILITY, WHETHER IN AN ACTION OF CONTRACT, TORT OR OTHERWISE,
> + * ARISING FROM, OUT OF OR IN CONNECTION WITH THE SOFTWARE OR THE USE OR=
 OTHER
> + * DEALINGS IN THE SOFTWARE.
> =C2=A0*/
>
> =C2=A0#ifndef _LINUX_FIREWIRE_CDEV_H
> Index: b/include/linux/firewire-constants.h
> =3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=
=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=
=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D
> --- a/include/linux/firewire-constants.h
> +++ b/include/linux/firewire-constants.h
> @@ -1,3 +1,28 @@
> +/*
> + * IEEE 1394 constants.
> + *
> + * Copyright (C) 2005-2007 =C2=A0Kristian Hoegsberg <krh@bitplanet.net>
> + *
> + * Permission is hereby granted, free of charge, to any person obtaining=
 a
> + * copy of this software and associated documentation files (the "Softwa=
re"),
> + * to deal in the Software without restriction, including without limita=
tion
> + * the rights to use, copy, modify, merge, publish, distribute, sublicen=
se,
> + * and/or sell copies of the Software, and to permit persons to whom the
> + * Software is furnished to do so, subject to the following conditions:
> + *
> + * The above copyright notice and this permission notice (including the =
next
> + * paragraph) shall be included in all copies or substantial portions of=
 the
> + * Software.
> + *
> + * THE SOFTWARE IS PROVIDED "AS IS", WITHOUT WARRANTY OF ANY KIND, EXPRE=
SS OR
> + * IMPLIED, INCLUDING BUT NOT LIMITED TO THE WARRANTIES OF MERCHANTABILI=
TY,
> + * FITNESS FOR A PARTICULAR PURPOSE AND NONINFRINGEMENT. =C2=A0IN NO EVE=
NT SHALL
> + * PRECISION INSIGHT AND/OR ITS SUPPLIERS BE LIABLE FOR ANY CLAIM, DAMAG=
ES OR
> + * OTHER LIABILITY, WHETHER IN AN ACTION OF CONTRACT, TORT OR OTHERWISE,
> + * ARISING FROM, OUT OF OR IN CONNECTION WITH THE SOFTWARE OR THE USE OR=
 OTHER
> + * DEALINGS IN THE SOFTWARE.
> + */
> +
> =C2=A0#ifndef _LINUX_FIREWIRE_CONSTANTS_H
> =C2=A0#define _LINUX_FIREWIRE_CONSTANTS_H
>
> @@ -21,7 +46,7 @@
> =C2=A0#define EXTCODE_WRAP_ADD =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =
=C2=A0 0x6
> =C2=A0#define EXTCODE_VENDOR_DEPENDENT =C2=A0 =C2=A0 =C2=A0 0x7
>
> -/* Juju specific tcodes */
> +/* Linux firewire-core (Juju) specific tcodes */
> =C2=A0#define TCODE_LOCK_MASK_SWAP =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 (0x=
10 | EXTCODE_MASK_SWAP)
> =C2=A0#define TCODE_LOCK_COMPARE_SWAP =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =
=C2=A0 =C2=A0 =C2=A0(0x10 | EXTCODE_COMPARE_SWAP)
> =C2=A0#define TCODE_LOCK_FETCH_ADD =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 (0x=
10 | EXTCODE_FETCH_ADD)
> @@ -36,7 +61,7 @@
> =C2=A0#define RCODE_TYPE_ERROR =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =
=C2=A0 0x6
> =C2=A0#define RCODE_ADDRESS_ERROR =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=
=A00x7
>
> -/* Juju specific rcodes */
> +/* Linux firewire-core (Juju) specific rcodes */
> =C2=A0#define RCODE_SEND_ERROR =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =
=C2=A0 0x10
> =C2=A0#define RCODE_CANCELLED =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =
=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A00x11
> =C2=A0#define RCODE_BUSY =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0=
 =C2=A0 =C2=A0 =C2=A0 0x12
>
>
> --
> Stefan Richter
> -=3D=3D=3D=3D=3D-=3D=3D-=3D- -=3D-- -=3D-=3D=3D
> http://arcgraph.de/sr/
>
>



