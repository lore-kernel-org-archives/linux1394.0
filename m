MIME-Version: 1.0
Sender: hoegsberg@gmail.com
In-Reply-To: <27dd34e60902020941q63f51f5yccbeeb381a5bdb75@mail.gmail.com>
References: <20090201134658.GR3665@sliepen.org>
	<27dd34e60902020941q63f51f5yccbeeb381a5bdb75@mail.gmail.com>
Date: Tue, 3 Feb 2009 10:45:00 -0500
Message-ID: <59ad55d30902030745j142780bbn58ec331edec90914@mail.gmail.com>
Subject: Re: GPLed code found in LGPL libraw1394 library
From: =?UTF-8?Q?Kristian_H=C3=B8gsberg?= <krh@bitplanet.net>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Dan Dennedy <dan@dennedy.org>
Cc: linux1394-devel@lists.sourceforge.net

On Mon, Feb 2, 2009 at 12:41 PM, Dan Dennedy <dan@dennedy.org> wrote:
> I am not ignoring you or this matter. Just waiting to hear from
> Kristian. Let's give it a few days before I am forced to make the GPL2
> changes you request.

That's a mistake, all code contributed to libraw1394 from me and Red
Hat should be licensed LGPL like the rest of the library.  Feel free
to change the license of the code in question to LGPL.

thanks,
Kristian

> On Sun, Feb 1, 2009 at 5:46 AM, Guus Sliepen <guus@debian.org> wrote:
>> Hello,
>>
>> I am the Debian maintainer for the libraw1394 packages. During a routine=
 check
>> performed by Frank Lichtenheld it was found that although the file COPYI=
NG.LIB
>> claims the library is LGPL v2.1, some new source files were introduced in
>> libraw1394 2.0.0 that contain a header claiming the files are GPL v2. Th=
e files
>> in question are:
>>
>> src/fw.c
>> src/fw.h
>> src/fw-iso.c
>>
>> According to the header these three files were written by Kristian Hoegs=
berg
>> <krh@bitplanet.net>.
>>
>> If the license of the mentioned file is in error, then Kristian should c=
hange
>> the copyright header.  If the license is correct, then the the library a=
s a
>> whole can only be redistributed under the terms of the GPL v2.  The file
>> COPYING.LIB should then be updated, and it is possible that some software
>> previously depending on libraw1394 is not allowed to link to it anymore.
>>
>> --
>> Met vriendelijke groet / with kind regards,
>>      Guus Sliepen <guus@debian.org>
>>
>> -----BEGIN PGP SIGNATURE-----
>> Version: GnuPG v1.4.9 (GNU/Linux)
>>
>> iEYEARECAAYFAkmFp9IACgkQAxLow12M2nuQqgCeI7forpxUkCj8i9Nk7FpjY9Sh
>> 8WEAn1E=EB=BD=B5=E2=93=97=E3=B2=A2=EC=83=99=EF=BA=89=EF=AE=8B=ED=88=8A=
=EC=A9=9F=E7=9A=9C
>> =3DWfk2
>> -----END PGP SIGNATURE-----
>>
>>
>
>
>
> --
> +-DRD-+
>



