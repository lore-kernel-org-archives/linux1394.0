Date: Tue, 20 Mar 2007 19:44:26 +0100 (CET)
From: Stefan Richter <stefanr@s5r6.in-berlin.de>
Subject: Re: more endianess annotations? (was Re: 1394 nasties on x86_64)
In-Reply-To: <59ad55d30703200730m128769f6q139a505db40a3681@mail.gmail.com>
Message-ID: <tkrat.f143f3e40b7d9790@s5r6.in-berlin.de>
References: <20070319164509.0effdc8f.akpm@linux-foundation.org> 
	<45FF8DE2.5080601@s5r6.in-berlin.de>
	<59ad55d30703200730m128769f6q139a505db40a3681@mail.gmail.com>
MIME-Version: 1.0
Content-Type: TEXT/PLAIN; CHARSET=iso-8859-1; charset="iso-8859-1"
Content-Transfer-Encoding: quoted-printable
Content-Disposition: INLINE
List-Id: <linux1394-devel.lists.sourceforge.net>
To: =?iso-8859-1?Q?Kristian_H=F8gsberg?= <krh@bitplanet.net>
Cc: linux1394-devel@lists.sourceforge.net

Kristian H=F8gsberg wrote:
> we byteswap the quadlets as they come in in fw-device:complete_transactio=
n.


Subject: firewire: ROM cache is CPU-endian

Puts a stray endian annotation down.

Signed-off-by: Stefan Richter <stefanr@s5r6.in-berlin.de>
---
Index: linux/drivers/firewire/fw-device.h
=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=
=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=
=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D
--- linux.orig/drivers/firewire/fw-device.h
+++ linux/drivers/firewire/fw-device.h
@@ -41,7 +41,7 @@ struct fw_device {
 	struct device device;
 	struct list_head link;
 	struct list_head client_list;
-	__be32 *config_rom;
+	u32 *config_rom;
 	size_t config_rom_length;
 	int config_rom_retries;
 	struct delayed_work work;

--=20
Stefan Richter
-=3D=3D=3D=3D=3D-=3D-=3D=3D=3D --=3D=3D =3D-=3D--
http://arcgraph.de/sr/




