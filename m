Subject: Re: [RFC] dynamic minor allocation below ieee1394 major number
From: Johannes Berg <johannes@sipsolutions.net>
In-Reply-To: <1138394427.20521.0.camel@localhost>
References: <1138235156.10202.11.camel@localhost>
	 <43D94139.7010302@s5r6.in-berlin.de> <1138361413.5983.22.camel@localhost>
	 <43DA7498.8000703@s5r6.in-berlin.de> <1138390474.5983.63.camel@localhost>
	 <43DA82E1.1040502@s5r6.in-berlin.de>  <1138394427.20521.0.camel@localhost>
Content-Type: multipart/signed; micalg=pgp-sha1; protocol="application/pgp-signature"; boundary="=-N5fhqRK+t7SQ+jxz0ZU7"
Message-Id: <1138396623.20521.9.camel@localhost>
Mime-Version: 1.0
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Fri Jan 27 13:18:08 2006
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Stefan Richter <stefanr@s5r6.in-berlin.de>
Cc: linux1394-devel@lists.sourceforge.net

--=-N5fhqRK+t7SQ+jxz0ZU7
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: quoted-printable

On Fri, 2006-01-27 at 21:40 +0100, Johannes Berg wrote:

> Is there any example driver that cares for nodes? Is there uevent/sysfs
> stuff for that already?

Ok. I took another look at nodemgr and found the following code:
        /* We only match unit directories */
        if (dev->platform_data !=3D &nodemgr_ud_platform_data)
                return 0;

Now, each node_entry also gets registered with class_device_register so
in theory I should be able to match it too in the match function.

How about adding a new flag IEEE1394_MATCH_NODE_ENTRY_NOT_UD so that I
can get node entries instead of unit directory entries?
This flag could, afaict, only be combined with IEEE1394_MATCH_VENDOR_ID
(judging from the contents of node_entry).

Then my driver could use that to attach to the node_entry :)

johannes

--=-N5fhqRK+t7SQ+jxz0ZU7
Content-Type: application/pgp-signature; name=signature.asc
Content-Description: This is a digitally signed message part

-----BEGIN PGP SIGNATURE-----
Comment: Johannes Berg (SIP Solutions)

iQIVAwUAQ9qNzaVg1VMiehFYAQKN9A/9F054031WKaIY+EtrEjn3cBiwxv238oW2
oKeN45DcTKxhHO1zG71jR8bTABDSWw4ZVLwpzqIqiTf2z4TV561Dbcbr5QF37EGx
4I+el8qZg9W0TPvk1aZJzfWYPAts8CCpPdQhSL0nt6EOpVnKx+mvmiUZw7neGvgi
AUL/HRjt9MFUFf8CWg6x65wYBeyZ2uENnEjELjvmsBJ6NKMPTmDv0j37vsTSENsl
SKntmrJcHgMynJG6fKa6Z2Kra5nOkIT8rKbHIEeaWiruS07ZJ0EST0GsgRiJDftw
+FlqnhVEA3Ckjgyx4ikBq81hCet5XcRmJ+zK4v67LdoOWfy8JkFxgzuUoatJ++qJ
O5NvD2Q09Qw7k1wVPesLvn8AIcmWBjh2kmKagPSXZxopAFu+g6ZGRuBEgorcNr3C
60oVmKalyQGsMJmURA+Ar8P00G1pfL4v75iim9s53AYcn0myupiuxFKMERqRD/bp
bMFJY+V3WMQXFv2KFuE7nDgro3ORZUiQfC4WY434uQUkePS4p3tASLTVh/BLYa0l
4Q6tiuMMRPuGeSkDHmH3E97NOOVt+2GSL+k/NmG0VluNGIflAPEA7WQnGqHSnN8j
sbprJdYtph9KIj7WzKBu3uzPsefOM24I9j1MSIFCaKpNlYWdGMi4Y0iR/ruGlTO7
r8naXgQIVO4=
=Zou3
-----END PGP SIGNATURE-----

--=-N5fhqRK+t7SQ+jxz0ZU7--




