Date: Mon, 17 Dec 2012 07:25:06 +0100
From: ralf.moder@kabelmail.de
Message-ID: <32bbe57dcc264b79866be09a7b1afa22@kabelmail.de>
Subject: Re: Re: function call fw_iso_resource_mange(..) (core-iso.c) does
	notreturn
MIME-Version: 1.0
Content-Type: multipart/alternative; 
	boundary="----99C745A3DA654469A7E5505002A8FD03"
List-Id: <linux1394-devel.lists.sourceforge.net>
To: stefanr@s5r6.in-berlin.de
Cc: linux1394-devel@lists.sourceforge.net

------99C745A3DA654469A7E5505002A8FD03
Content-type: text/plain; charset="Windows-1252"
Content-Transfer-Encoding: quoted-printable

Well, that is possible (and i will test it today) but not very probably bec=
ause with the same hardware but kernel 2.4.31 and old firewire stack (ieee1=
394) we never had such problems.

 Ralf Moder
  Von: stefanr@s5r6.in-berlin.de
 Gesendet: 14.12.2012 20:18
 An: muadib1968@kabelmail.de
 Kopie: linux1394-devel@lists.sourceforge.net
 Betreff: Re: function call fw_iso_resource_mange(..) (core-iso.c) does not=
return

 On Dec 14 Ralf Moder wrote:
 > Actual kernel version: 3.4.10=20
 [...]
 > wait_for_completion [...] never returns in case of failure. A bus reset
 > at a bad moment was my first suspicion but a firespy trace from all lock
 > requests looks good. For every lock request there is also a lock respons=
e.=20

 But are there also AT-req and AR-resp interrupts issued by the local link
 layer controller? IIRC the drivers rely on receiving those. OTOH certain
 buggy LLCs (the JMicron ones) occasionally drop into the state in which
 they don't send DMA related interrupts anymore, and thereby block our
 kernel threads indefinitely.
 --=20
 Stefan Richter
 -=3D=3D=3D=3D=3D-=3D=3D=3D-- =3D=3D-- -=3D=3D=3D-
 http://arcgraph.de/sr/=

------99C745A3DA654469A7E5505002A8FD03
Content-Transfer-Encoding: quoted-printable
MIME-Version: 1.0
Content-Type: text/plain; charset="Windows-1252"

<div style=3D"margin: 5px;padding:0;font-family: Arial; font-size: 13px;">W=
ell, that is possible (and i will test it today) but not very probably beca=
use with the same hardware but kernel 2.4.31 and old firewire stack (ieee13=
94) we never had such problems.<br />
<br />
Ralf Moder<br />
<hr />
Von: stefanr@s5r6.in-berlin.de<br />
Gesendet: 14.12.2012 20:18<br />
An: muadib1968@kabelmail.de<br />
Kopie: linux1394-devel@lists.sourceforge.net<br />
Betreff: Re: function call fw_iso_resource_mange(..) (core-iso.c) does notr=
eturn<br />
<hr />
<br />
On Dec 14 Ralf Moder wrote:<br />
&gt; Actual kernel version: 3.4.10 <br />
[...]<br />
&gt; wait_for_completion [...] never returns in case of failure. A bus rese=
t<br />
&gt; at a bad moment was my first suspicion but a firespy trace from all lo=
ck<br />
&gt; requests looks good. For every lock request there is also a lock respo=
nse. <br />
<br />
But are there also AT-req and AR-resp interrupts issued by the local link<b=
r />
layer controller?  IIRC the drivers rely on receiving those.  OTOH certain<=
br />
buggy LLCs (the JMicron ones) occasionally drop into the state in which<br =
/>
they don't send DMA related interrupts anymore, and thereby block our<br />
kernel threads indefinitely.<br />
-- <br />
Stefan Richter<br />
-=3D=3D=3D=3D=3D-=3D=3D=3D-- =3D=3D-- -=3D=3D=3D-<br />
http://arcgraph.de/sr/</div>=

------99C745A3DA654469A7E5505002A8FD03--




