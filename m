Subject: RE: Problem with 2.6.3 - vanilla
From: Dale K Dicks <dale_d@telusplanet.net>
Reply-To: dale_d@telusplanet.net
Content-Type: multipart/signed; micalg=pgp-sha1; protocol="application/pgp-signature"; boundary="=-2Q8/Y8lrG2e9Zx2suNRj"
Message-Id: <1077378011.4840.8.camel@linuxbox.home.bluffs.ab.ca>
Mime-Version: 1.0
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Sat Feb 21 07:48:01 2004
List-Id: <linux1394-devel.lists.sourceforge.net>
To: linux1394-devel@lists.sourceforge.net

--=-2Q8/Y8lrG2e9Zx2suNRj
Content-Type: multipart/alternative; boundary="=-MKa4+Mt4heLYqBhFqKP5"

--=-MKa4+Mt4heLYqBhFqKP5
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: quoted-printable

I hooked my iPod up today on 2.6.3 (unpatched) and it worked fine, then
I rmmod sbp2 and ohci1394 and went away.

I came back about an hour later and wanted to to some mure stuff with it
and reconnected, modprobed ohci1394 and sbp2 and it created /dev/sdb,
/dev/sdb1, /dev/sdb2 instead of the usual sda devices.

Just thought I'd let you guys know.

DKD
Calgary, Alberta, Canada
dale_D at telusplanet dot net

--
This message has been scanned for viruses and dangerous
content by MailScanner (using the f-prot virus scanner),
and is believed to be clean.


--=-MKa4+Mt4heLYqBhFqKP5
Content-Transfer-Encoding: quoted-printable
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"

<!DOCTYPE HTML PUBLIC "-//W3C//DTD HTML 4.0 TRANSITIONAL//EN">
<HTML>
<HEAD>
  <META HTTP-EQUIV=3D"Content-Type" CONTENT=3D"text/html; CHARSET=3DUTF-8">
  <META NAME=3D"GENERATOR" CONTENT=3D"GtkHTML/3.0.9">
</HEAD>
<BODY>
I hooked my iPod up today on 2.6.3 (unpatched) and it worked fine, then I r=
mmod sbp2 and ohci1394 and went away.<BR>
<BR>
I came back about an hour later and wanted to to some mure stuff with it an=
d reconnected, modprobed ohci1394 and sbp2 and it created /dev/sdb, /dev/sd=
b1, /dev/sdb2 instead of the usual sda devices.<BR>
<BR>
Just thought I'd let you guys know.<BR>
<BR>
<TABLE CELLSPACING=3D"0" CELLPADDING=3D"0" WIDTH=3D"100%">
<TR>
<TD>
DKD<BR>
Calgary, Alberta, Canada<BR>
dale_D at telusplanet dot net
</TD>
</TR>
</TABLE>

</BODY>
<BR>--
<BR>This message has been scanned for viruses and dangerous
<BR>dangerous content by
<A HREF=3D"http://www.mailscanner.info/"><B>MailScanner</B></A> (using the =
<A HREF=3D"http://www.f-prot.com"><B>F-Prot Virus Scanner</B></A>),
<BR>and is believed to be clean.
</HTML>

--=-MKa4+Mt4heLYqBhFqKP5--

--=-2Q8/Y8lrG2e9Zx2suNRj
Content-Type: application/pgp-signature; name=signature.asc
Content-Description: This is a digitally signed message part

-----BEGIN PGP SIGNATURE-----
Version: GnuPG v1.2.3 (GNU/Linux)

iD8DBQBAN3vbTy0R239cY34RAqN2AKCuANIyMubUb7NljRL7M7UygA6BLwCffE+m
yRunpogSu3kpesJAgwjqXqQ=
=BEs+
-----END PGP SIGNATURE-----

--=-2Q8/Y8lrG2e9Zx2suNRj--




