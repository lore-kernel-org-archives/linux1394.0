Message-ID: <002901c284dd$957f4520$2b7be792@ict.ru.ac.za>
From: "John Shepherd" <g99s2711@campus.ru.ac.za>
Subject: Bug in amdtp write_fop.
MIME-Version: 1.0
Content-Type: multipart/alternative;
	boundary="----=_NextPart_000_0026_01C284EE.5585A520"
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Tue Nov  5 07:12:05 2002
List-Id: <linux1394-devel.lists.sourceforge.net>
To: linux1394-devel@lists.sourceforge.net

This is a multi-part message in MIME format.

------=_NextPart_000_0026_01C284EE.5585A520
Content-Type: text/plain; charset="iso-8859-1"
Content-Transfer-Encoding: quoted-printable

hi -

i am not too certain, but to me this looks like a bug in amdtp_write f_op:

size_t length;
=20
 if (s->packet_pool =3D=3D NULL)
  return -EBADFD;

 /* Fill the circular buffer from the input buffer and...
    ...handler frees a packet list.
  */

 for (i =3D 0; i < count; i +=3D length) {
          p =3D buffer_put_bytes(s->input, count, &length);
          copy_from_user(p, buffer + i, length);
          if (s->input->length < s->input->size)
               continue;

                .
                .
                .
                .
}

i cannot see where the length var is ever assigned any value...i am wonderi=
ng maybe this could cause some strange errors.
=20=20
john.

"Here lies one whose name was writ in water"
                                                                    - John =
Keats.

=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=
=3D=3D=3D=3D=3D=3D=3D
John Shepherd

Dept. of Computer Science
Rhodes University
Grahamstown
South Africa
6140.
=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=
=3D=3D=3D=3D=3D=3D=3D

------=_NextPart_000_0026_01C284EE.5585A520
Content-Transfer-Encoding: quoted-printable
MIME-Version: 1.0
Content-Type: text/plain; charset="iso-8859-1"

<!DOCTYPE HTML PUBLIC "-//W3C//DTD HTML 4.0 Transitional//EN">
<HTML><HEAD>
<META content=3D"text/html; charset=3Diso-8859-1" http-equiv=3DContent-Type>
<META content=3D"MSHTML 5.00.2920.0" name=3DGENERATOR>
<STYLE></STYLE>
</HEAD>
<BODY background=3D"" bgColor=3D#ffffff>
<DIV><FONT face=3D"Courier New CYR" size=3D2><FONT face=3D"Times New Roman"=
>hi=20
-<BR><BR>i am not too certain, but to me this looks like a bug in amdtp_wri=
te=20
f_op:<BR><BR></FONT>size_t length;<BR>&nbsp;<BR>&nbsp;if (s-&gt;packet_pool=
 =3D=3D=20
NULL)<BR>&nbsp; return -EBADFD;<BR><BR>&nbsp;/* Fill the circular buffer fr=
om=20
the input buffer and...<BR>&nbsp;&nbsp;&nbsp; ...handler frees a packet=20
list.<BR>&nbsp; */<BR><BR>&nbsp;for (i =3D 0; i &lt; count; i +=3D length)=
=20
{<BR>&nbsp;&nbsp;&nbsp; &nbsp; &nbsp;&nbsp;&nbsp; p =3D=20
buffer_put_bytes(s-&gt;input, count, &amp;length);<BR>&nbsp; &nbsp;&nbsp;&n=
bsp;=20
&nbsp;&nbsp;&nbsp; copy_from_user(p, buffer + i, length);<BR>&nbsp;&nbsp;&n=
bsp;=20
&nbsp;&nbsp;&nbsp; &nbsp; if (s-&gt;input-&gt;length &lt;=20
s-&gt;input-&gt;size)<BR>&nbsp;&nbsp;&nbsp; &nbsp;&nbsp;&nbsp;=20
&nbsp;&nbsp;&nbsp; &nbsp;&nbsp; continue;</FONT></DIV>
<DIV>&nbsp;</DIV>
<DIV><FONT face=3D"Courier New CYR" size=3D2>&nbsp;&nbsp;&nbsp; &nbsp;&nbsp=
;&nbsp;=20
&nbsp;&nbsp;&nbsp; &nbsp;&nbsp;&nbsp; .</FONT></DIV>
<DIV><FONT face=3D"Courier New CYR" size=3D2>&nbsp;&nbsp;&nbsp; &nbsp;&nbsp=
;&nbsp;=20
&nbsp;&nbsp;&nbsp; &nbsp;&nbsp;&nbsp; .</FONT></DIV>
<DIV><FONT face=3D"Courier New CYR" size=3D2>&nbsp;&nbsp;&nbsp; &nbsp;&nbsp=
;&nbsp;=20
&nbsp;&nbsp;&nbsp; &nbsp;&nbsp;&nbsp; .</FONT></DIV>
<DIV><FONT face=3D"Courier New CYR"=20
size=3D2>&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;=
&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;.</FONT></DIV>
<DIV><FONT face=3D"Courier New CYR" size=3D2>}</FONT></DIV>
<DIV><BR><FONT size=3D2>i&nbsp;cannot see where the length var is ever assi=
gned=20
any value...i am wondering maybe this could cause some strange=20
errors.</FONT></DIV>
<DIV><FONT size=3D2>&nbsp; </FONT></DIV>
<DIV><FONT size=3D2>john.</FONT></DIV>
<DIV><BR><FONT size=3D2>"Here lies one whose name was writ in=20
water"<BR>&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp=
;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&n=
bsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp=
;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&n=
bsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp=
;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;=20
- John Keats.<BR><BR>=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=
=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D<BR>John=20
Shepherd<BR><BR>Dept. of Computer Science<BR>Rhodes=20
University<BR>Grahamstown<BR>South=20
Africa<BR>6140.<BR>=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=
=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D</FONT></DIV></BODY></HTML>

------=_NextPart_000_0026_01C284EE.5585A520--




