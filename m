Date: Tue, 18 Dec 2012 06:55:27 +0100
From: ralf.moder@kabelmail.de
Message-ID: <f6108f90867b4708b8eb1e7bf9e04079@kabelmail.de>
Subject: Re: Re: function call fw_iso_resource_mange(..) (core-iso.c)
	doesnotreturn
MIME-Version: 1.0
Content-Type: multipart/alternative; 
	boundary="----658B5992CDAB4D5ABCA36E1B20F04A4B"
List-Id: <linux1394-devel.lists.sourceforge.net>
To: linux1394-devel@lists.sourceforge.net

------658B5992CDAB4D5ABCA36E1B20F04A4B
Content-type: text/plain; charset="Windows-1252"
Content-Transfer-Encoding: quoted-printable

I see neither a AT-req interrupt nor a AT-resp interrupt in case of failure=
. What i see is a bus reset after calling fw_iso_resource_manage(..). In th=
e good case (bandwidth allocation successful), i didn't see this bus reset.=
 Is it possible, that a bus reset at wrong time can cause this failure? Per=
haps wrong handling of such a bus reset? Or fw_send_request(..) don't recog=
nize this bus reset (generation change)?

 Ralf Moder

  Von: stefanr@s5r6.in-berlin.de
 Gesendet: 17.12.2012 08:00
 An: ralf.moder@kabelmail.de
 Kopie: linux1394-devel@lists.sourceforge.net
 Betreff: Re: function call fw_iso_resource_mange(..) (core-iso.c) doesnotr=
eturn

 On Dec 17 ralf.moder@kabelmail.de wrote:
 > Well, that is possible (and i will test it today) but not very probably
 > because with the same hardware but kernel 2.4.31 and old firewire stack
 > (ieee1394) we never had such problems.
 >=20
 > Ralf Moder
 > Von: stefanr@s5r6.in-berlin.de
 > Gesendet: 14.12.2012 20:18
 > An: muadib1968@kabelmail.de
 > Kopie: linux1394-devel@lists.sourceforge.net
 > Betreff: Re: function call fw_iso_resource_mange(..) (core-iso.c) does n=
otreturn
 >=20
 > On Dec 14 Ralf Moder wrote:
 > > Actual kernel version: 3.4.10=20
 > [...]
 > > wait_for_completion [...] never returns in case of failure. A bus reset
 > > at a bad moment was my first suspicion but a firespy trace from all lo=
ck
 > > requests looks good. For every lock request there is also a lock respo=
nse.=20
 >=20
 > But are there also AT-req and AR-resp interrupts issued by the local link
 > layer controller? IIRC the drivers rely on receiving those.

 Notably, missing AT-req would hang fw_run_transaction(), again IIRC.

 > OTOH certain
 > buggy LLCs (the JMicron ones) occasionally drop into the state in which
 > they don't send DMA related interrupts anymore, and thereby block our
 > kernel threads indefinitely.

 The older kernel drivers did not hang in this way, nor did the newer
 kernel drivers up until some point. Earlier, the drivers observed a
 time-out and retracted packets from the outgoing DMA queue which had
 already been made visible to the LLC. Now, we never do that but wait for
 the LLC to generate an AT-req event. (Exception: bus_reset_work() drains
 packets from the two AT queues without AT-req/resp events.) This change
 was done because the former strategy lacked synchronization between CPU
 and PCI device. So we traded race condition against DoS.

 However; first let's see whether you get interrupts.
 --=20
 Stefan Richter
 -=3D=3D=3D=3D=3D-=3D=3D=3D-- =3D=3D-- =3D---=3D
 http://arcgraph.de/sr/

 --------------------------------------------------------------------------=
----
 LogMeIn Rescue: Anywhere, Anytime Remote support for IT. Free Trial
 Remotely access PCs and mobile devices and provide instant support
 Improve your efficiency, and focus on delivering more value-add services
 Discover what IT Professionals Know. Rescue delivers
 http://p.sf.net/sfu/logmein_12329d2d
 _______________________________________________
 mailing list linux1394-devel@lists.sourceforge.net
 https://lists.sourceforge.net/lists/listinfo/linux1394-devel=

------658B5992CDAB4D5ABCA36E1B20F04A4B
Content-Transfer-Encoding: quoted-printable
MIME-Version: 1.0
Content-Type: text/plain; charset="Windows-1252"

<div style=3D"margin: 5px;padding:0;font-family: Arial; font-size: 13px;"><=
div style=3D"margin: 5px; padding: 0px; font-family: arial; font-size: 13px=
;">I see neither a AT-req interrupt nor a AT-resp interrupt in case of
failure. What i see is a bus reset after calling
fw_iso_resource_manage(..). In the good case (bandwidth allocation
successful), i didn't see this bus reset. Is it possible, that a bus
reset at wrong time can cause this failure? Perhaps wrong handling of
such a bus reset? Or fw_send_request(..) don't recognize this bus reset
(generation change)?<br />
<br />
Ralf Moder<br />
<br />
<hr />
Von: stefanr@s5r6.in-berlin.de<br />
Gesendet: 17.12.2012 08:00<br />
An: ralf.moder@kabelmail.de<br />
Kopie: linux1394-devel@lists.sourceforge.net<br />
Betreff: Re: function call fw_iso_resource_mange(..) (core-iso.c) doesnotre=
turn<br />
<hr />
<br />
On Dec 17 ralf.moder@kabelmail.de wrote:<br />
&gt; Well, that is possible (and i will test it today) but not very probabl=
y<br />
&gt; because with the same hardware but kernel 2.4.31 and old firewire stac=
k<br />
&gt; (ieee1394) we never had such problems.<br />
&gt; <br />
&gt;  Ralf Moder<br />
&gt;   Von: stefanr@s5r6.in-berlin.de<br />
&gt;  Gesendet: 14.12.2012 20:18<br />
&gt;  An: muadib1968@kabelmail.de<br />
&gt;  Kopie: linux1394-devel@lists.sourceforge.net<br />
&gt;  Betreff: Re: function call fw_iso_resource_mange(..) (core-iso.c) doe=
s notreturn<br />
&gt; <br />
&gt;  On Dec 14 Ralf Moder wrote:<br />
&gt;  &gt; Actual kernel version: 3.4.10 <br />
&gt;  [...]<br />
&gt;  &gt; wait_for_completion [...] never returns in case of failure. A bu=
s reset<br />
&gt;  &gt; at a bad moment was my first suspicion but a firespy trace from =
all lock<br />
&gt;  &gt; requests looks good. For every lock request there is also a lock=
 response. <br />
&gt; <br />
&gt;  But are there also AT-req and AR-resp interrupts issued by the local =
link<br />
&gt;  layer controller? IIRC the drivers rely on receiving those.<br />
<br />
Notably, missing AT-req would hang fw_run_transaction(), again IIRC.<br />
<br />
&gt;  OTOH certain<br />
&gt;  buggy LLCs (the JMicron ones) occasionally drop into the state in whi=
ch<br />
&gt;  they don't send DMA related interrupts anymore, and thereby block our=
<br />
&gt;  kernel threads indefinitely.<br />
<br />
The older kernel drivers did not hang in this way, nor did the newer<br />
kernel drivers up until some point.  Earlier, the drivers observed a<br />
time-out and retracted packets from the outgoing DMA queue which had<br />
already been made visible to the LLC.  Now, we never do that but wait for<b=
r />
the LLC to generate an AT-req event.  (Exception: bus_reset_work() drains<b=
r />
packets from the two AT queues without AT-req/resp events.)  This change<br=
 />
was done because the former strategy lacked synchronization between CPU<br =
/>
and PCI device.  So we traded race condition against DoS.<br />
<br />
However; first let's see whether you get interrupts.<br />
-- <br />
Stefan Richter<br />
-=3D=3D=3D=3D=3D-=3D=3D=3D-- =3D=3D-- =3D---=3D<br />
http://arcgraph.de/sr/<br />
<br />
---------------------------------------------------------------------------=
---<br />
LogMeIn Rescue: Anywhere, Anytime Remote support for IT. Free Trial<br />
Remotely access PCs and mobile devices and provide instant support<br />
Improve your efficiency, and focus on delivering more value-add services<br=
 />
Discover what IT Professionals Know. Rescue delivers<br />
http://p.sf.net/sfu/logmein_12329d2d<br />
_______________________________________________<br />
mailing list linux1394-devel@lists.sourceforge.net<br />
https://lists.sourceforge.net/lists/listinfo/linux1394-devel</div></div>=

------658B5992CDAB4D5ABCA36E1B20F04A4B--




