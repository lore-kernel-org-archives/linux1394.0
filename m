MIME-Version: 1.0
From: "Vladimir Chernyshov" <greengrass@writeme.com>
Subject: Re: eth1394 in 2.4.27 is not interoperable with 2.6.7
Message-Id: <20040902141733.2AC1528CB4@ws1-1a.us4.outblaze.com>
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Thu Sep  2 07:18:20 2004
Content-Type: text/plain; charset="iso-8859-1"
Content-Transfer-Encoding: quoted-printable
Content-Disposition: inline
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Steve Kinneberg <kberg@pobox.com>
Cc: linux1394-devel@lists.sourceforge.net

Hi,

Well, if it's not possible to include the proper fix into the official 2.4 =
kernels, why not include the wrong fix meanwhile? :-) Anyway, AFAIK the off=
icial fix is just a library to build a config ROM, according to instruction=
s in the controller's driver (ohci1394 or other); and the wrong fix just is=
 just the same thing done without the help of the library, and only in a pa=
rticular controller's driver (ohci1394).

I think many people would be happy if the Linux IEEE1394 hosts would be int=
eroperable at least with other Linux hosts, and not necessarily with compet=
ing operating systems :-)

Here is the minimum set of changes from the email I mentioned:

--- rev926/branches/linux-2.4/ohci1394.c Fri May 2 23:43:27 2003
+++ work/branches/linux-2.4/ohci1394.c Fri May 9 12:51:11 2003
@@ -3207,6 +3207,7 @@
        cf_put_keyval(&cr, 0x03, reg_read(ohci,OHCI1394_VendorID) & 0xFFFFF=
F);
        cf_put_refer(&cr, 0x81, 2);
/* Textual description unit */
        cf_put_keyval(&cr, 0x0c, 0x0083c0);	/* Node capabilities */
+	cf_put_refer(&cr, 0xD1, 3);	/* IP/1394 Unit Directory */
/* NOTE: Add other unit referers here, and append at bottom */
        cf_unit_end(&cr);
@@ -3215,6 +3216,28 @@
        cf_put_keyval(&cr, 0, 0);
        cf_put_1quad(&cr, 0);
        cf_put_str(&cr, "Linux OHCI-1394");
+	cf_unit_end(&cr);
+
+	/* IP/1394 Unit Directory */
+	cf_unit_begin(&cr, 3);
+	cf_put_keyval(&cr, 0x12, 0x0000005E);	/* unit_spec_ID */
+	cf_put_refer(&cr, 0x81, 7);	/* textual descriptor */
+	cf_put_keyval(&cr, 0x13, 0x00000001);	/* unit_sw_version */
+	cf_put_refer(&cr, 0x81, 8);	/* textual descriptor */
+	cf_unit_end(&cr);
+
+	/* Textual Descriptor - "IANA" */
+	cf_unit_begin(&cr, 7);
+	cf_put_keyval(&cr, 0, 0);
+	cf_put_1quad(&cr, 0);
+	cf_put_str(&cr, "IANA");
+	cf_unit_end(&cr);
+
+	/* Textual Descriptor - "IPv4" */
+	cf_unit_begin(&cr, 8);
+	cf_put_keyval(&cr, 0, 0);
+	cf_put_1quad(&cr, 0);
+	cf_put_str(&cr, "IPv4");
        cf_unit_end(&cr);
        ohci->csr_config_rom_length=3Dcr.data - ohci->csr_config_rom_cpu;

regards,
Vladimir

----- Original Message -----
From: Steve Kinneberg <kberg@pobox.com>
Date: Wed, 01 Sep 2004 08:15:07 -0700
To: Vladimir Chernyshov <greengrass@writeme.com>
Subject: Re: eth1394 in 2.4.27 is not interoperable with 2.6.7

> On Wed, 2004-09-01 at 02:49, Vladimir Chernyshov wrote:
> > Greetings to linux1394 developers,
> >=20
> > Ethernet over IEEE1394 implementation in 2.4.27 kernels is not
> > interoprable with 2.6.7 kernels. The latter nowadays requires its peer
> > to have a unit directory in its config ROM advertising ethernet
> > capability, but the former is still missing it.
>=20
> The eth1394 driver in the 2.4 kernels is not interoperable with anything
> but itself.  That is because eth1394 in the 2.4 kernels does not comply
> with RFC 2734.  The eth1394 driver in kernels newer than 2.6.4 do comply
> with RFC 2734 and thus work with other implementations of IPv4 over 1394
> (i.e., talks to WinXP and Mac OS X).
>=20
> >=20
> > There was a patch to add the ethernet unit directory to ohci1394.c
> > some time ago in this list. Although it is not a proper way to solve
> > the problem, it does work. Are there any plans to fix this
> > interoperability problem in this or another, proper, way in the
> > official 2.4 kernels?
>=20
> The patch to modify ohci1394 was the wrong way to solve the problem.  If
> you need a compliant eth1394 driver for the 2.4 kernels, you can use the
> code in the config-rom-2.4 branch in the Subversion repository.  Simply
> replace the entire contents of drivers/ieee1394 with what is in that
> branch.
>=20
> 1394 development for 2.4 kernels is frozen.  Only bug fixes will be
> applied to the 2.4 code.  The code in the config-rom-2.4 branch
> implements far too many new features to be officially included in the
> 2.4 kernel.  It is not possible to break out just the eth1394 changes as
> all the changes in the config-rom-2.4 branch are required for proper
> compliance with RFC 2734.
>=20
>=20
> --=20
> Steve Kinneberg
>=20




