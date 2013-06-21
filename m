MIME-Version: 1.0
In-Reply-To: <20130621083053.638adc2b@stein>
References: <CAMpL_JFUVFuMgkhgo2kjfRgUbM64F+Bd38jcpdNDPZaaiB0QFw@mail.gmail.com>
	<CAMpL_JGe85KEsJi7vSJLJN3-mTmU8u7SMZNMMEOtKzZHFqEu9w@mail.gmail.com>
	<20130615103958.38e6eaa5@stein>
	<CAMpL_JGkMZXAoZSPv8FJZV09tyD=2o+yd1Dq_xVsu_48+Sk-Gg@mail.gmail.com>
	<CAE7CMYqAyo2H9==H9D-cMxnhOW3Wdg2njwAVeu==vE9gssc4Fw@mail.gmail.com>
	<CAMpL_JGbQDaz01hvyYCzXfPZOjwAfVY+UBUty2gMhCVbtbXjyg@mail.gmail.com>
	<CAMpL_JFXoEY-pw7XDjBkTTM-RO6g80+P1SQUK6yXXHaoCCTACA@mail.gmail.com>
	<CAE7CMYqw74sKCpDAqFbB=NNCsXTArFcF0XJUN_hJqRhGuxLjMg@mail.gmail.com>
	<20130621082040.2ea765f7@stein> <20130621083053.638adc2b@stein>
Date: Fri, 21 Jun 2013 16:58:58 +0200
Message-ID: <CAMpL_JEBQO1FGWWTVY2PfCinaxRvfV8GH65CCn3MOkKDxoWvBA@mail.gmail.com>
Subject: Re: [libdc] Fwd: libdc1394 and ladybug3
From: Josep Bosch <jep250@gmail.com>
Content-Type: multipart/alternative; boundary=001a11c2f0e0763ccf04dfab4dd9
List-Id: <linux1394-devel.lists.sf.net>
To: Stefan Richter <stefanr@s5r6.in-berlin.de>
Cc: david.moore@gmail.com, linux1394-devel@lists.sf.net, libdc1394-devel <libdc1394-devel@lists.sourceforge.net>

--001a11c2f0e0763ccf04dfab4dd9
Content-Type: text/plain; charset=ISO-8859-1

Hi Stefan and David,

Thanks for your help. I'm not sure if I have something here because
obviously I'm far away to understand fully what's going on with libdc and
the controllers.
So, I did some tests with 8160bpp and 800mb/s. I started with a small
height (that means I was getting partially the image) and worked fine. I
increased slowly the height until it stopped working, and that was at an
exact height of 2585px. (At 2586 problems start)

The debug messages at height=2580 are like:

libdc1394 debug: Juju: got iso event, cycle 0x1bf8, header_len 4088
libdc1394 debug: Juju: using cycle 0x19fa (diff was 63750)
libdc1394 debug: Juju: frame latency 63999 us
Image bytes: 4169280
Padding bytes: 480
Position in the DMA ring: 1
Packets per frame: 511
Width: 1616, Height: 2580
libdc1394 debug: Juju: got iso event, cycle 0x2186, header_len 4088
libdc1394 debug: Juju: using cycle 0x1ec8 (diff was 63750)
libdc1394 debug: Juju: frame latency 64009 us
Image bytes: 4169280
Padding bytes: 480
Position in the DMA ring: 2
Packets per frame: 511
Width: 1616, Height: 2580


When height=2590

libdc1394 debug: Juju: got iso event, cycle 0x7995, header_len 4096
libdc1394 debug: Juju: using cycle 0x7796 (diff was 64250)
libdc1394 debug: Juju: frame latency 64584 us
Image bytes: 4201600
Padding bytes: 800
Position in the DMA ring: 0
Packets per frame: 515
Width: 1616, Height: 2600
libdc1394 debug: Juju: got iso event, cycle 0x7998, header_len 24
libdc1394 debug: Juju: using cycle 0x7996 (diff was 64250)
libdc1394 debug: Juju: frame latency 7332 us
Image bytes: 4201600
Padding bytes: 800
Position in the DMA ring: 1
Packets per frame: 515
Width: 1616, Height: 2600
libdc1394 debug: Juju: got iso event, cycle 0x7e64, header_len 4096
libdc1394 debug: Juju: using cycle 0x7c65 (diff was 64250)
libdc1394 debug: Juju: frame latency 64465 us
Image bytes: 4201600
Padding bytes: 800
Position in the DMA ring: 2
Packets per frame: 515
Width: 1616, Height: 2600

That clearly shows that the problems starts when the header_len gets up to
4096. If I'm not wrong this header_len is the result of Pakets per frame*8
right?

So I guess this is related with what Stefan was pointing out? Right?

Any suggestions? Ideas for tests?


2013/6/21 Stefan Richter <stefanr@s5r6.in-berlin.de>

> On Jun 21 Stefan Richter wrote:
> > On Jun 18 Josep Bosch wrote:
> > > > But in my new ubuntu distro 12.04 that is using the new juju stack,
> if
> > > > I set a package size of 9792 the images are totally black or black
> > > > with some horizontal gray stripes... If I set 8160bpp, then I can get
> > > > some good frames, but some are totally black and most of them are
> > > > repeated in the time...
> [...whereas video1394 works...]
> > I think this narrows down the possibilities of problem causes to one of
> > the following, or to an unfortunate combination of the following:
> >
> >   a) The controller's IR DMA unit copes well when programmed by video1394
> >      which AFAIR uses buffer-fill mode, but perhaps has a hardware bug
> >      when programmed by firewire-ohci which uses packet-per-buffer mode
> >      (in a special way even which involves at least two buffers for each
> >      packet).  If such a hardware bug exists, it would obviously be one
> >      which is specific to large packets == large 1394 bandwidth usage.
> >
> >   b) Maybe firewire-ohci has got a bug WRT packets that require buffers
> >      larger than 3x 4096 in total (with headers).
>
> I meant to write:  larger than 2x 4096 bytes i.e. larger than 2 pages
> (The separate header buffer for putting aside the packet header involves
> another page though AFAIU.)
>
> >   c) Maybe libdc1394's juju backend has got a bug.  Not sure how simple
> or
> >      complex the IR DMA buffer handling code in libdc1394 is; maybe it's
> >      simple enough that a libdc1394 developer can eliminate this
> >      possibility a priori.
> --
> Stefan Richter
> -=====-===-= -==- =-=-=
> http://arcgraph.de/sr/
>

--001a11c2f0e0763ccf04dfab4dd9
Content-Transfer-Encoding: quoted-printable
MIME-Version: 1.0
Content-Type: text/plain; charset="ISO-8859-1"

<div dir=3D"ltr">Hi Stefan and David,<br><br>Thanks for your help. I&#39;m =
not sure if I have something here because obviously I&#39;m far away to und=
erstand fully what&#39;s going on with libdc and the controllers.<br>So, I =
did some tests with 8160bpp and 800mb/s. I started with a small height (tha=
t means I was getting partially the image) and worked fine. I increased slo=
wly the height until it stopped working, and that was at an exact height of=
 2585px. (At 2586 problems start)<br>
<br>The debug messages at height=3D2580 are like:<br><br><div><div>libdc139=
4 debug: Juju: got iso event, cycle 0x1bf8, header_len 4088</div><div>libdc=
1394 debug: Juju: using cycle 0x19fa (diff was 63750)</div><div>libdc1394 d=
ebug: Juju: frame latency 63999 us</div>
<div>Image bytes: 4169280<br></div><div>Padding bytes: 480</div><div>Positi=
on in the DMA ring: 1</div><div>Packets per frame: 511</div><div>Width: 161=
6, Height: 2580</div><div>libdc1394 debug: Juju: got iso event, cycle 0x218=
6, header_len 4088<br>
</div><div>libdc1394 debug: Juju: using cycle 0x1ec8 (diff was 63750)</div>=
<div>libdc1394 debug: Juju: frame latency 64009 us</div><div>Image bytes: 4=
169280<br></div><div>Padding bytes: 480</div><div>Position in the DMA ring:=
 2</div>
<div>Packets per frame: 511</div><div>Width: 1616, Height: 2580</div></div>=
<div><br></div><div><br></div><div style>When height=3D2590</div><div style=
><br></div><div style><div>libdc1394 debug: Juju: got iso event, cycle 0x79=
95, header_len 4096</div>
<div>libdc1394 debug: Juju: using cycle 0x7796 (diff was 64250)</div><div>l=
ibdc1394 debug: Juju: frame latency 64584 us</div><div>Image bytes: 4201600=
<br></div><div>Padding bytes: 800</div><div>Position in the DMA ring: 0</di=
v>
<div>Packets per frame: 515</div><div>Width: 1616, Height: 2600</div><div>l=
ibdc1394 debug: Juju: got iso event, cycle 0x7998, header_len 24<br></div><=
div>libdc1394 debug: Juju: using cycle 0x7996 (diff was 64250)</div><div>
libdc1394 debug: Juju: frame latency 7332 us</div><div>Image bytes: 4201600=
<br></div><div>Padding bytes: 800</div><div>Position in the DMA ring: 1</di=
v><div>Packets per frame: 515</div><div>Width: 1616, Height: 2600</div>
<div>libdc1394 debug: Juju: got iso event, cycle 0x7e64, header_len 4096<br=
></div><div>libdc1394 debug: Juju: using cycle 0x7c65 (diff was 64250)</div=
><div>libdc1394 debug: Juju: frame latency 64465 us</div><div>Image bytes: =
4201600<br>
</div><div>Padding bytes: 800</div><div>Position in the DMA ring: 2</div><d=
iv>Packets per frame: 515</div><div>Width: 1616, Height: 2600</div><div sty=
le><br>That clearly shows that the problems starts when the header_len gets=
 up to 4096. If I&#39;m not wrong this header_len is the result of Pakets p=
er frame*8 right?<br>
<br>So I guess this is related with what Stefan was pointing out? Right?<br=
><br>Any suggestions? Ideas for tests?<br></div></div></div><div class=3D"g=
mail_extra"><br><br><div class=3D"gmail_quote">2013/6/21 Stefan Richter <sp=
an dir=3D"ltr">&lt;<a href=3D"mailto:stefanr@s5r6.in-berlin.de" target=3D"_blank">=
stefanr@s5r6.in-berlin.de</a>&gt;</span><br>
<blockquote class=3D"gmail_quote" style=3D"margin:0 0 0 .8ex;border-left:1p=
x #ccc solid;padding-left:1ex"><div class=3D"im">On Jun 21 Stefan Richter w=
rote:<br>
&gt; On Jun 18 Josep Bosch wrote:<br>
</div><div class=3D"im">&gt; &gt; &gt; But in my new ubuntu distro 12.04 th=
at is using the new juju stack, if<br>
&gt; &gt; &gt; I set a package size of 9792 the images are totally black or=
 black<br>
&gt; &gt; &gt; with some horizontal gray stripes... If I set 8160bpp, then =
I can get<br>
&gt; &gt; &gt; some good frames, but some are totally black and most of the=
m are<br>
&gt; &gt; &gt; repeated in the time...<br>
</div>[...whereas video1394 works...]<br>
<div class=3D"im">&gt; I think this narrows down the possibilities of probl=
em causes to one of<br>
&gt; the following, or to an unfortunate combination of the following:<br>
&gt;<br>
&gt; =A0 a) The controller&#39;s IR DMA unit copes well when programmed by =
video1394<br>
&gt; =A0 =A0 =A0which AFAIR uses buffer-fill mode, but perhaps has a hardwa=
re bug<br>
&gt; =A0 =A0 =A0when programmed by firewire-ohci which uses packet-per-buff=
er mode<br>
&gt; =A0 =A0 =A0(in a special way even which involves at least two buffers =
for each<br>
&gt; =A0 =A0 =A0packet). =A0If such a hardware bug exists, it would obvious=
ly be one<br>
&gt; =A0 =A0 =A0which is specific to large packets =3D=3D large 1394 bandwi=
dth usage.<br>
&gt;<br>
&gt; =A0 b) Maybe firewire-ohci has got a bug WRT packets that require buff=
ers<br>
&gt; =A0 =A0 =A0larger than 3x 4096 in total (with headers).<br>
<br>
</div>I meant to write: =A0larger than 2x 4096 bytes i.e. larger than 2 pag=
es<br>
(The separate header buffer for putting aside the packet header involves<br>
another page though AFAIU.)<br>
<div class=3D"im HOEnZb"><br>
&gt; =A0 c) Maybe libdc1394&#39;s juju backend has got a bug. =A0Not sure h=
ow simple or<br>
&gt; =A0 =A0 =A0complex the IR DMA buffer handling code in libdc1394 is; ma=
ybe it&#39;s<br>
&gt; =A0 =A0 =A0simple enough that a libdc1394 developer can eliminate this=
<br>
&gt; =A0 =A0 =A0possibility a priori.<br>
</div><div class=3D"HOEnZb"><div class=3D"h5">--<br>
Stefan Richter<br>
-=3D=3D=3D=3D=3D-=3D=3D=3D-=3D -=3D=3D- =3D-=3D-=3D<br>
<a href=3D"http://arcgraph.de/sr/" target=3D"_blank">http://arcgraph.de/sr/=
</a><br>
</div></div></blockquote></div><br></div>

--001a11c2f0e0763ccf04dfab4dd9--

