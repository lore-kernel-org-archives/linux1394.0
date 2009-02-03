MIME-Version: 1.0
Sender: ddennedy@gmail.com
In-Reply-To: <59ad55d30902030745j142780bbn58ec331edec90914@mail.gmail.com>
References: <20090201134658.GR3665@sliepen.org>
	<27dd34e60902020941q63f51f5yccbeeb381a5bdb75@mail.gmail.com>
	<59ad55d30902030745j142780bbn58ec331edec90914@mail.gmail.com>
Date: Tue, 3 Feb 2009 10:01:43 -0800
Message-ID: <27dd34e60902031001m4070cc1al548c75966ac4b336@mail.gmail.com>
Subject: Re: GPLed code found in LGPL libraw1394 library
From: Dan Dennedy <dan@dennedy.org>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
List-Id: <linux1394-devel.lists.sourceforge.net>
To: =?ISO-8859-1?Q?Kristian_H=F8gsberg?= <krh@bitplanet.net>
Cc: linux1394-devel@lists.sourceforge.net

On Tue, Feb 3, 2009 at 7:45 AM, Kristian H=C3=B8gsberg <krh@bitplanet.net> wro=
te:
> On Mon, Feb 2, 2009 at 12:41 PM, Dan Dennedy <dan@dennedy.org> wrote:
>> I am not ignoring you or this matter. Just waiting to hear from
>> Kristian. Let's give it a few days before I am forced to make the GPL2
>> changes you request.
>
> That's a mistake, all code contributed to libraw1394 from me and Red
> Hat should be licensed LGPL like the rest of the library.  Feel free
> to change the license of the code in question to LGPL.

I made this change in my git tree with a reference to this e-mail in
the mailing list.

Guus, I suppose you would like a  new release tarball? It's not a
problem. Look for it tomorrow.

>> On Sun, Feb 1, 2009 at 5:46 AM, Guus Sliepen <guus@debian.org> wrote:
>>> Hello,
>>>
>>> I am the Debian maintainer for the libraw1394 packages. During a routin=
e check
>>> performed by Frank Lichtenheld it was found that although the file COPY=
ING.LIB
>>> claims the library is LGPL v2.1, some new source files were introduced =
in
>>> libraw1394 2.0.0 that contain a header claiming the files are GPL v2. T=
he files
>>> in question are:
>>>
>>> src/fw.c
>>> src/fw.h
>>> src/fw-iso.c
>>>
>>> According to the header these three files were written by Kristian Hoeg=
sberg
>>> <krh@bitplanet.net>.
>>>
>>> If the license of the mentioned file is in error, then Kristian should =
change
>>> the copyright header.  If the license is correct, then the the library =
as a
>>> whole can only be redistributed under the terms of the GPL v2.  The file
>>> COPYING.LIB should then be updated, and it is possible that some softwa=
re
>>> previously depending on libraw1394 is not allowed to link to it anymore.
>>>
>>> --
>>> Met vriendelijke groet / with kind regards,
>>>      Guus Sliepen <guus@debian.org>
>>>
>>> -----BEGIN PGP SIGNATURE-----
>>> Version: GnuPG v1.4.9 (GNU/Linux)
>>>
>>> iEYEARECAAYFAkmFp9IACgkQAxLow12M2nuQqgCeI7forpxUkCj8i9Nk7FpjY9Sh
>>> 8WEAn1E=EB=BD=B5=E2=93=97=E3=B2=A2=EC=83=99=EF=BA=89=EF=AE=8B=ED=88=8A=
=EC=A9=9F=E7=9A=9C
>>> =3DWfk2
>>> -----END PGP SIGNATURE-----
>>>
>>>
>>



