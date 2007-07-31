Date: Tue, 31 Jul 2007 21:02:56 +0200 (CEST)
From: Stefan Richter <stefanr@s5r6.in-berlin.de>
Subject: Re: [PATCH] firewire: fw-core: shrink the init function
In-Reply-To: <59ad55d30707311027s6c0b6acaoc96d93aee17d463d@mail.gmail.com>
Message-ID: <tkrat.77d622bd3156e3d7@s5r6.in-berlin.de>
References: <tkrat.547ee89000c481c3@s5r6.in-berlin.de>
	<59ad55d30707311027s6c0b6acaoc96d93aee17d463d@mail.gmail.com>
MIME-Version: 1.0
Content-Type: TEXT/PLAIN; CHARSET=iso-8859-1; charset="iso-8859-1"
Content-Transfer-Encoding: quoted-printable
Content-Disposition: INLINE
List-Id: <linux1394-devel.lists.sourceforge.net>
To: =?iso-8859-1?Q?Kristian_H=F8gsberg?= <krh@bitplanet.net>
Cc: =?iso-8859-1?Q?Kristian_H=F8gsberg?= <krh@redhat.com>, linux1394-devel@lists.sourceforge.net

On 31 Jul, Kristian H=F8gsberg wrote:
> On 7/28/07, Stefan Richter <stefanr@s5r6.in-berlin.de> wrote:
...
>> -       retval =3D fw_core_add_descriptor(&vendor_id_descriptor);
>> -       BUG_ON(retval < 0);
>> -       retval =3D fw_core_add_descriptor(&model_id_descriptor);
>> -       BUG_ON(retval < 0);
>> +       BUG_ON(fw_core_add_address_handler(&topology_map, &topology_map_=
region)
>> +           || fw_core_add_address_handler(&registers, &registers_region)
>> +           || fw_core_add_descriptor(&vendor_id_descriptor)
>> +           || fw_core_add_descriptor(&model_id_descriptor));
>>
>>         return 0;
>>  }
>=20
> Ugh, I think readability takes a hit here... maybe we could do something =
like:
>=20
>     retval =3D a();
>     retval +=3D b();
>     retval +=3D c();
>     BUG_ON(retval < 0);
>=20
> Kristian

What about this?

--- linux-2.6.22-rc5.orig/drivers/firewire/fw-transaction.c
+++ linux-2.6.22-rc5/drivers/firewire/fw-transaction.c
@@ -886,19 +886,12 @@ static int __init fw_core_init(void)
 		return fw_cdev_major;
 	}
=20
-	retval =3D fw_core_add_address_handler(&topology_map,
-					     &topology_map_region);
-	BUG_ON(retval < 0);
-
-	retval =3D fw_core_add_address_handler(&registers,
-					     &registers_region);
-	BUG_ON(retval < 0);
-
-	/* Add the vendor textual descriptor. */
-	retval =3D fw_core_add_descriptor(&vendor_id_descriptor);
-	BUG_ON(retval < 0);
-	retval =3D fw_core_add_descriptor(&model_id_descriptor);
-	BUG_ON(retval < 0);
+	BUG_ON(
+	    fw_core_add_address_handler(&topology_map,
+					&topology_map_region) < 0 ||
+	    fw_core_add_address_handler(&registers, &registers_region) < 0 ||
+	    fw_core_add_descriptor(&vendor_id_descriptor) < 0 ||
+	    fw_core_add_descriptor(&model_id_descriptor) < 0);
=20
 	return 0;
 }


Of course it's marked __init, thus thrown away right after the module
was loaded AFAIK.  I.e. looks count more than object size here.  Maybe
the original code is it then.
--=20
Stefan Richter
-=3D=3D=3D=3D=3D-=3D-=3D=3D=3D -=3D=3D=3D =3D=3D=3D=3D=3D
http://arcgraph.de/sr/




