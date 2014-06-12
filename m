MIME-Version: 1.0
Sender: ddennedy@gmail.com
In-Reply-To: <2449171402585117@web14h.yandex.ru>
References: <2449171402585117@web14h.yandex.ru>
Date: Thu, 12 Jun 2014 09:10:37 -0700
Message-ID: <CABBVo1m+B8-C5h8MY5JXyMj4FS4aE9yyqKYa_u2vYW0wyrG9UQ@mail.gmail.com>
Subject: Re: LibRaw1394 strange behaviour
From: Dan Dennedy <dan@dennedy.org>
Content-Type: multipart/alternative; boundary=bcaec51a8d1038a8b204fba5cd49
List-Id: <linux1394-devel.lists.sourceforge.net>
To: =?UTF-8?B?0JvQsNGA0LjQvtC90L7QsiDQlNCw0L3QuNC40Ls=?= <lariondan@yandex.ru>, linux1394-devel@lists.sourceforge.net

--bcaec51a8d1038a8b204fba5cd49
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

It has been a while since I worked on libraw1394. We should include
linux1394-devel mailing list. Has anyone else on the list run into this or
have any comment about it?


On Thu, Jun 12, 2014 at 7:58 AM, =D0=9B=D0=B0=D1=80=D0=B8=D0=BE=D0=BD=D0=BE=
=D0=B2 =D0=94=D0=B0=D0=BD=D0=B8=D0=B8=D0=BB <lariondan@yandex.ru>
wrote:

> Dear Dan,
>
> I've noticed a strange instruction in LibRaw1394 v2.1.0, which leads to
> unexpected behaviour:
>
> for (i =3D 0; i < length / 4; i++)
>         buffer[i] =3D cpu_to_be32(rom[offset + i]);
>
> It is in file fw.c, line 1400.
> First of all, rom seems to be in BE at this point, so it would be logical
> to call be32_to_cpu instead (even though these two functions are identica=
l).
> But the main thing is that it is not needed here at all. This swap leads
> to an unexpected situation when ROMs got with raw1394_read and
> raw1394_get_config_rom differ from each other, even though they should me
> identical.
>
> It also leads to strange results such as 0x34393331 instead of 0x31333934
> in bus ID register, invalid GUIDs and so on.
>
> With best regards,
> Daniil Larionov
>



--=20
+-DRD-+

--bcaec51a8d1038a8b204fba5cd49
Content-Transfer-Encoding: quoted-printable
MIME-Version: 1.0
Content-Type: text/plain; charset="UTF-8"

<div dir=3D"ltr">It has been a while since I worked on libraw1394. We shoul=
d include linux1394-devel mailing list. Has anyone else on the list run int=
o this or have any comment about it?=C2=A0</div><div class=3D"gmail_extra">=
<br><br>
<div class=3D"gmail_quote">On Thu, Jun 12, 2014 at 7:58 AM, =D0=9B=D0=B0=D1=
=80=D0=B8=D0=BE=D0=BD=D0=BE=D0=B2 =D0=94=D0=B0=D0=BD=D0=B8=D0=B8=D0=BB <spa=
n dir=3D"ltr">&lt;<a href=3D"mailto:lariondan@yandex.ru" target=3D"_blank"=
>lariondan@yandex.ru</a>&gt;</span> wrote:<br><blockquote class=3D"gmail_q=
uote" style=3D"margin:0 0 0 .8ex;border-left:1px #ccc solid;padding-left:1e=
x">
<div>Dear Dan,</div><div>=C2=A0</div><div>I&#39;ve noticed a strange instru=
ction in LibRaw1394 v2.1.0, which leads to unexpected behaviour:</div><div>=
=C2=A0</div><div>for (i =3D 0; i &lt; length / 4; i++)<br>=C2=A0=C2=A0=C2=
=A0 =C2=A0=C2=A0=C2=A0 buffer[i] =3D cpu_to_be32(rom[offset + i]);</div>
<div>=C2=A0</div><div>It is in file fw.c, line 1400.</div><div>First of all=
, rom seems to be in BE at this point, so it would be logical to call be32_=
to_cpu instead (even though these two functions are identical).</div><div>B=
ut the main thing is that it is not needed here at all. This swap leads to =
an unexpected situation when ROMs got with raw1394_read and raw1394_get_con=
fig_rom differ from each other, even though they should me identical.</div>
<div>=C2=A0</div><div>It also leads to strange results such as 0x34393331 i=
nstead of 0x31333934 in bus ID register, invalid GUIDs and so on.</div><div=
>=C2=A0</div><div>With best regards,</div><div>Daniil Larionov</div>
</blockquote></div><br><br clear=3D"all"><div><br></div>-- <br>+-DRD-+
</div>

--bcaec51a8d1038a8b204fba5cd49--



