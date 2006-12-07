Mime-Version: 1.0 (Apple Message framework v752.2)
In-Reply-To: <mailman.0.1165452724.10472.linux1394-devel@lists.sourceforge.net>
References: <mailman.0.1165452724.10472.linux1394-devel@lists.sourceforge.net>
Content-Type: multipart/signed; protocol="application/pgp-signature";
	micalg=pgp-sha1; boundary="Apple-Mail-11-316416995"
Message-Id: <8C871747-EAF5-4619-99C5-DFCD5C84257B@dyne.org>
From: xant <xant@dyne.org>
Subject: iSight audio driver + csr1212.c patch
Date: Thu, 7 Dec 2006 02:24:54 +0100
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: linux1394-devel@lists.sourceforge.net

This is an OpenPGP/MIME signed message (RFC 2440 and 3156)
--Apple-Mail-11-316416995
Content-Type: multipart/mixed; boundary=Apple-Mail-10-316416765

--Apple-Mail-10-316416765
Content-Type: text/plain;
	charset=US-ASCII;
	delsp=yes;
	format=flowed
Content-Transfer-Encoding: 7bit

Hi,

During the last weeks I have worked on a linux driver to support the  
audio unit
included in the apple iSight firewire camera.
I've released code and some info regarding how to compile and use it  
at the url:
http://lisight.sourceforge.net .

I made it in kernel space, instead of using the raw1394 userspace  
interface, because
I needed an ALSA device to be created to let me access the isight  
microphone  from
different  applications.

I had just one little problem and, to make it works properly, I had  
to apply a little patch to
csr1212.c (in the linux ieee1394 subtree).
The actual implementation of the "csr1212_key_id_type_map" table  
doesn't support some
node types ... and iSight uses some of them for the audio unit. This  
limit makes the csr
scanning routine to never see the audio unit node , and consequently  
my driver probe()
routine to be never called and I have no way to hook an isight device  
when it is inserted.

The patch is really small but I still don't know if it may break  
anything elsewhere in the
ieee1394 core ... but it doesn't seem so harmful to me. On my system  
everything is working
fine but I think that more tests are still needed ... I don't have so  
much firewire devices at
home beyond the isight (just some storage devices).

Please, let me know if there is a cleaner way to have the audio node  
detected correctly
and if you plan to include this modification (or the cleaner one)in  
future releases.
If you have time to look at lisight sourcecode, your suggestions are  
welcome  :)


Ciao,
Andrea.


--Apple-Mail-10-316416765
Content-Transfer-Encoding: 7bit
Content-Type: application/octet-stream; x-unix-mode=0644;
	name=lisight-kernel.patch
Content-Disposition: attachment;
	filename=lisight-kernel.patch

--- linux-source-2.6.18/drivers/ieee1394/csr1212.c	2006-09-20 05:42:06.000000000 +0200
+++ linux-source-2.6.18.xpatched/drivers/ieee1394/csr1212.c	2006-11-28 17:34:11.000000000 +0100
@@ -47,14 +47,14 @@
 #define __D (1 << CSR1212_KV_TYPE_DIRECTORY)
 #define __L (1 << CSR1212_KV_TYPE_LEAF)
 static const u_int8_t csr1212_key_id_type_map[0x30] = {
-	0,			/* Reserved */
+	__C,			/* Reserved */
 	__D | __L,		/* Descriptor */
 	__I | __D | __L,	/* Bus_Dependent_Info */
 	__I | __D | __L,	/* Vendor */
 	__I,			/* Hardware_Version */
 	0, 0,			/* Reserved */
-	__D | __L,		/* Module */
-	0, 0, 0, 0,		/* Reserved */
+	__D | __L | __I,		/* Module */
+	__I, 0, 0, 0,		/* Reserved */
 	__I,			/* Node_Capabilities */
 	__L,			/* EUI_64 */
 	0, 0, 0,		/* Reserved */

--Apple-Mail-10-316416765--

--Apple-Mail-11-316416995
content-type: application/pgp-signature; x-mac-type=70674453;
	name=PGP.sig
content-description: This is a digitally signed message part
content-disposition: inline; filename=PGP.sig
content-transfer-encoding: 7bit

-----BEGIN PGP SIGNATURE-----
Version: GnuPG v1.4.0 (Darwin)

iD8DBQFFd21rnd4wko2qf7oRAm76AJ42fxJMN3A7SNp03TaSFFuSWrD4xQCfSgfK
rW++4B1fkCixiE1wvmnRs1A=
=ld78
-----END PGP SIGNATURE-----

--Apple-Mail-11-316416995--



