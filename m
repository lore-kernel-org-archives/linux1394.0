Subject: RE: mpeg2-TS player
From: Justin Cormack <justin@street-vision.com>
In-Reply-To: <GMENJCJCLBGFECNECBNHAEKKCBAA.moota4@mmslab.kangwon.ac.kr>
References: <GMENJCJCLBGFECNECBNHAEKKCBAA.moota4@mmslab.kangwon.ac.kr>
Message-Id: <1037795160.24165.5.camel@lotte>
Mime-Version: 1.0
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Wed Nov 20 04:27:01 2002
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Moota4 <moota4@mmslab.kangwon.ac.kr>
Cc: linux1394-devel@lists.sourceforge.net

On Wed, 2002-11-20 at 06:35, =EC=9D=B4=EC=84=B1=EC=9A=A9 wrote:
> >  I can explain how to patch XINE to play a stream coming in via 1394
>=20
> Great!!!
>=20
> Can you explain how to patch XINE for stream play?
>=20
> Then, explain to me..=20
>=20
> Thanks...=20
>=20
> P.S
> I have tested SD level play a stream coming in via 1394, So I got satisfi=
ed result(play is good)
> But, HD level play is BAD,=20
> Do you have any solution?

download the DVB cvs, and use the tools in the apps directory eg ts2ps
to extract a ps from the ts, then mplayer or xine will play it. Works
fine for me with a dvb card, so should work with mpeg1394. I have not
tried encoding a ts, but the tools should do that too.

With regard to HD, I dont know as I have no HD mpeg equipment, but I
suspect that it is just an mpeg issue not a 1394 issue. Try the DVB
(linuxtv.org) mailing list, or teh Xine mailing lists - it is probably
not hard, just a few small fixes.





