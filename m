Subject: Re: [RFC] dynamic minor allocation below ieee1394 major number
From: Johannes Berg <johannes@sipsolutions.net>
In-Reply-To: <1138386782.5983.50.camel@localhost>
References: <1138235156.10202.11.camel@localhost>
	 <43D94139.7010302@s5r6.in-berlin.de>  <1138386782.5983.50.camel@localhost>
Content-Type: multipart/signed; micalg=pgp-sha1; protocol="application/pgp-signature"; boundary="=-FuRQSGtw4JpT3SujtiiG"
Message-Id: <1138389893.5983.56.camel@localhost>
Mime-Version: 1.0
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Fri Jan 27 11:26:02 2006
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Stefan Richter <stefanr@s5r6.in-berlin.de>
Cc: linux1394-devel@lists.sourceforge.net

--=-FuRQSGtw4JpT3SujtiiG
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: quoted-printable

On Fri, 2006-01-27 at 19:33 +0100, Johannes Berg wrote:
>=20
> +       if (unlikely(MAJOR(chardev->dev) !=3D IEEE1394_MAJOR))
> +               return;=20

Hmm. Maybe I should make this a BUG_ON().

johannes

--=-FuRQSGtw4JpT3SujtiiG
Content-Type: application/pgp-signature; name=signature.asc
Content-Description: This is a digitally signed message part

-----BEGIN PGP SIGNATURE-----
Comment: Johannes Berg (SIP Solutions)

iQIVAwUAQ9pzgqVg1VMiehFYAQKSfw//fR9hNBJejkDoBYduEzBXON7XwenU58hw
m8S3iUqil8vqW89dtUpIVRMgsPYN8paVVDwVkMBsT8fUVyLMQg9/JVmJG5G+3O2Q
zUafdiHZmftLw8sDTGJ6G6JxreuuRhsMRuUYaez1ut71mNIEnAicnKpK5QGVBRdU
KTxyhSaCkNAtYOx2Dy/RUxzab0DfiuUzdpT7ty79FfbyNUBdTf19XTVTpHUavu2N
N9zxCeJLM60tSE0vOjCIx7bPhAnI4Y93Io/JiXElRNLdwbsnIeqWrA2E6G3R+po4
inZIePppt5szJKD7pe/vHh4solzDKKBkVRNW4kCj4krLDrrz+4FwK5H84sW06eOY
GkDybLBsgdWRwEZbo7qTYEPzSJa8xVoJ5Qs1PTcWEg4/RMYTVmzt8N67QcXAcjgr
E66xcGlZR2Y9mPmclFaYBcUGG15EdBTCRa2fkOkRo7EplCP9D/4fldZIAin3EViY
we6b3iuyi4rRVZZhQEmr2JuURwya1/WopVWDgPW5RLs6fD8rbyyIY6aJdmrj8U6r
a7tiSKQCGEms7G8y3xEntR303jmYTliPUJjY/qY4cCmB8I0xNAU371pRtjhh9J+T
L29xigNNeAMhQbrxN8/nAsI2rFi37fnyePgXBN+dVGo+8GuHBqQnY8yJYbBDxfDK
StdCiCCtqVM=
=8qe2
-----END PGP SIGNATURE-----

--=-FuRQSGtw4JpT3SujtiiG--




