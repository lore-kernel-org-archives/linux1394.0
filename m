Subject: per-device raw1394 interface?
From: Johannes Berg <johannes@sipsolutions.net>
Content-Type: multipart/signed; micalg=pgp-sha1; protocol="application/pgp-signature"; boundary="=-9NsrO71YlCNkNIKKxC8s"
Message-Id: <1138627419.20521.102.camel@localhost>
Mime-Version: 1.0
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Mon Jan 30 05:24:12 2006
List-Id: <linux1394-devel.lists.sourceforge.net>
To: linux1394-devel@lists.sourceforge.net

--=-9NsrO71YlCNkNIKKxC8s
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: quoted-printable

While writing mem1394 I realised that the raw1394 interface has a major
drawback: once you allow users to access it, they have access to all
devices on the bus and can do arbitrary things on the bus. This seems
bad for the case where you have multiple devices, so I'm thinking one
could have the kernel check these things by creating a raw1394 device
that is bound to a specific guid and no operations are allowed that
would affect other devices.

I'm not too familiar with it all -- does this sound feasible? Would it
be useful? Would it be possible to support the entire raw1394 interface
for this device, but filter and deny things that affect the wrong
device, so that user space programs need not change except
opening /dev/raw1394-<guid> instead of /dev/raw1394?

johannes

--=-9NsrO71YlCNkNIKKxC8s
Content-Type: application/pgp-signature; name=signature.asc
Content-Description: This is a digitally signed message part

-----BEGIN PGP SIGNATURE-----
Comment: Johannes Berg (SIP Solutions)

iQIVAwUAQ94TWKVg1VMiehFYAQJLtQ//Y4jJBhksWDBCx7rPTLA29LmOU134AwvB
RV4BOxiNEvqwg0F98sNOhXsWbHekKLeAh04ERwEJcEL3AkHx83Db6kSqbdhAILvD
RjpIm/Ft7c+DASJrHXF9RB8WzJeU7bixSt3aXQ571YkAA54i5SpxBigaFvfDNWSW
FhhYbx/QtGBJPMplihmHmktxgcgSn/0TMxwbVLTjhQH743jt/7oSDjxkeiiEhRSL
IMw9JM3/Mo6U67po8KuRwSU0rCLqJG1TzlttEMmPSOF7kBypnumVSki2mw0WRGOS
kN8aG3FzJr6QDD0fOx7tPMOEJwxIKrE6JsUPIOnlEL9E8C1Oa6vbOEYM7fuw9Mlm
ow2rJ34nCincvaq5cPBhCDuzxzhhTiL/5MN8fD4VX1k8H9qBSCbQsflatmtO/cCM
e2hBKxCm8StVGe5aCgtPjuz8ytaFtbwdoObSiIzaoC0lAXbdmZhiw0fY7zVyRXB/
4dJmroc+z7vYxBJDSjEdX2uSfFoA07N1UONOrhvHJkT9/6TIB5Gh8+jwiFI+dgWY
DYM0ZrzyrK52CDZTAhtQOpQNvzZSMAuKiHT356/hAeLS9RmiwtXv4L8U0SrX0zzQ
bNpmTAvE65QKfcs2qd/FznIWm/uaQCW468gCjuAtT1pdNsdVaJ01D4gN68gvcA50
FsdAU2fRqLM=
=2QKz
-----END PGP SIGNATURE-----

--=-9NsrO71YlCNkNIKKxC8s--




