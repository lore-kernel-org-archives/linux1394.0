Subject: RE: mpeg2-TS player
From: Dan Dennedy <dan@dennedy.org>
In-Reply-To: <GMENJCJCLBGFECNECBNHOEKICBAA.moota4@mmslab.kangwon.ac.kr>
References: <GMENJCJCLBGFECNECBNHOEKICBAA.moota4@mmslab.kangwon.ac.kr>
Message-Id: <1037832774.6600.202.camel@kino.dennedy.org>
Mime-Version: 1.0
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Wed Nov 20 15:02:02 2002
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
List-Id: <linux1394-devel.lists.sourceforge.net>
To: =?UTF-8?Q?=EC=9D=B4=EC=84=B1?= =?UTF-8?Q?=EC=9A=A9?= <moota4@mmslab.kangwon.ac.kr>
Cc: Linux1394dev <linux1394-devel@lists.sourceforge.net>

On Wed, 2002-11-20 at 01:01, =EC=9D=B4=EC=84=B1=EC=9A=A9 wrote:
> Thank you for your help..
>=20
> Um.. I want MPEG2-TS stream player likes XINE that can play mpeg1394 stre=
am thru mpeg1394 driver NOT local

Tomorrow, I can provide you with a program that will capture mpeg2-ts to
disk if that helps, but like I said earlier, it requires absolute latest
versions. I have successfuly used mpgtx.sf.net to demux to a playable SD
video elementary program stream. I have not yet figured out a system for
get a muxed a/v program stream nor a playable HD video stream using
mplayer or mpeg2dec. However, I have not spent too much time on that.
However, eventually, I would like to split and join at GOP boundaries,
remux to TS, and be able to send it back over 1394 to an external
decoder.








