Date: Thu, 3 Dec 2009 22:48:49 +0100 (CET)
From: Stefan Richter <stefanr@s5r6.in-berlin.de>
Subject: Re: FireWire drivers changes in Linux 2.6.32
In-Reply-To: <200912032211.24758.arnold@arnoldarts.de>
Message-ID: <tkrat.5e552b87076c5bf8@s5r6.in-berlin.de>
References: <4B0196FD.9040402@s5r6.in-berlin.de>
	<4B181794.4050004@s5r6.in-berlin.de>
	<b170af450912031210p1e73c102q45c3896c632d0981@mail.gmail.com>
	<200912032211.24758.arnold@arnoldarts.de>
MIME-Version: 1.0
Content-Type: TEXT/PLAIN; CHARSET=iso-8859-2; charset="iso-8859-2"
Content-Transfer-Encoding: quoted-printable
Content-Disposition: INLINE
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Arnold Krille <arnold@arnoldarts.de>
Cc: linux1394-devel@lists.sourceforge.net, =?iso-8859-2?Q?Rafa=B3_Mi=B3ecki?= <zajec5@gmail.com>

On  3 Dec, Arnold Krille wrote:
> On Thursday 03 December 2009 21:10:29 Rafa=B3 Mi=B3ecki wrote:
>> 2009/12/3 Stefan Richter <stefanr@s5r6.in-berlin.de>:
>> > Linux 2.6.32 (final) has been released yesterday with the following
>> > additional firewire driver updates:
>> > firewire-ohci:
>> >  - Fix start-on-cycle feature of isochronous transmissions and
>> >    receptions.
>> >  - Expose isochronous transmit cycle timestamps to firewire-core
>> >    and thus to userspace drivers.
>> This puts new firewire stack on the same level as old one, doesn't it?
>> Great work! :)
>=20
> Yes and no.
>=20
> Yes, because it should allow ffado to use the new stack (through the modi=
fied=20
> libraw1394).
> No, because the new stack is still missing for example support for access=
ing=20
> more then one device on the bus. Which actually leaves me out of using it=
=20
> productively as I have currently two sound devices connected to the devel=
oping=20
> machine...

This FCP related issue isn't actually as clear-cut.  For example, a
single thread will definitely be able to control more than one device.
But I guess that FFADO (as the jackd driver) uses more than one thread
for that, not to mention extra processes for ffado-mixer, right?  But
even then, I have seen two programs running FCP handlers at the same
time (multiple gscanbus's, Kino) although I would have expected that to
fail as things currently stand.

Still, at best this would be a matter of luck right now rather than a
properly implemented (and rather fundamental) feature.

> Its a step in the right direction and gives distros one more argument to =
not=20
> even install modules for the old stack. So lets get Jay Fenlason to conne=
ct=20
> both his audio-device and his video camera and fix the resulting problems=
 :-)

Either he or I will surely take care of that; I for one have means to
replicate that issue with 100% certainty, which is a good start to get
it fixed.

Some additional "yes and no"s:

There remain some further regressions from the old to the new stack:

1.  Controller support:
1.1 Apple Uninorth v1 integrated controller.  Well, almost nobody has
    still working hardware, especially none of the currently active
    driver developers.  (As if there were that many there...)
1.2 NVidia NForce 2 integrated controller.  Frankly, I don't care much
    because that one doesn't work for several people with ohci1394
    either, even though ohci1394 contains some old and severely ugly
    hacks to supposedly get NForce 2 working.
1.3 ALi M52xx.  I have got onoe of these and finally picked up working
    on this issue again at the last weekend.  Alas the only thing which
    I found out now is that matters are actually more obscure than I
    hoped.

2.  Variable split transaction time-out.  This is a feature needed for
    full spec compliance, and more importantly, for reliability of
    certain control operations of certain devices... among them a range
    of audio devices as far as I have heard.  (My own BeBoB based test
    device here has not been affected by this missing feature so far,
    but I haven't used it to its full functionality yet.)

3.  Interoperability with an in-kernel FireWire DVB driver called
    firedtv.  It shouldn't have taken so long, but this is finally going
    to be fixed in 2.6.33(-rc1) as the necessary updates have been
    committed to the linuxtv.org repository now.

In contrast to that, there is also a boatload of features, reliability
improvements, and security enhancements in the new drivers which the old
drivers lack.  It's all that stuff that has been on wishlists for the
old stack for many years but never happened --- but it's all there in
the new stack now. :-)

And all that implemented in less than half the lines of code because the
old stack has gathered so much fluff over the years.
--=20
Stefan Richter
-=3D=3D=3D=3D=3D-=3D=3D--=3D =3D=3D-- ---=3D=3D
http://arcgraph.de/sr/




