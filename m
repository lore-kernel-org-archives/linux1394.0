From: Jonathan Woithe <jwoithe@localhost>
Message-Id: <200612062248.kB6Mm6YH014957@turbo.physics.adelaide.edu.au>
Subject: Re: [ANNOUNCE] New firewire stack
Date: Thu, 7 Dec 2006 09:18:06 +1030 (CST)
In-Reply-To: <59ad55d30612061228m2d0c85a7y9fd95338dfeaf525@mail.gmail.com>
	from "=?UTF-8?Q?Kristian_H=C3=B8gsberg?=" at Dec 06,
	2006 03:28:27 PM
MIME-Version: 1.0
Content-Type: text/plain; charset="iso-8859-1"
Content-Transfer-Encoding: quoted-printable
List-Id: <linux1394-devel.lists.sourceforge.net>
To: =?UTF-8?Q?Kristian_H=C3=B8gsberg?= <krh@bitplanet.net>
Cc: mhaenel@baumeroptronic.de, linux1394-devel@lists.sourceforge.net, stefanr@s5r6.in-berlin.de, Jonathan Woithe <jwoithe@localhost>

> > I haven't had a chance to look over the new stack.  However, as a freeb=
ob
> > developer I would like to add my voice to those emphasising that it is =
IMHO
> > important that libraw1394 be ported to the new stack early OR that a "n=
early
> > compatible" library takes its place.  There are now quite a large numbe=
r of
> > applications which use libraw1394 (dvgrab, kino, cinelerra, freebob bei=
ng
> > the major ones which spring to mind).
>=20
> Yes, agreed.  In my mail to H=C3=A4nel above I outlined my plans for a
> libraw1394 compatibility API.  At the same time, though, I believe I
> can provide a more userspace friendly API that frees you from having
> to worry about bus resets and device rescans.

That could be helpful and perhaps remove a lot of boilerplate code from
userspace applications.

> > I'm not necessarily pushing for binary compatibility between a "traditi=
onal
> > libraw1394" and one which talks to the new stack; although that would be
> > ideal there may be very good technical reasons why this couldn't or
> > shouldn't be done.  For me the important thing is that any source-level
> > changes be straightforward and not require the rewriting of vast amount=
s of
> > code, especially in the iso streaming area (which is of course yet to be
> > implemented in the new stack).
>=20
> One thing that my raw1394-compatibility library wont support is the
> legacy iso IO suport, and asynchronous streaming isn't high on my list
> either.  As for the raw iso streaming, that should be possible to get
> working, but I expect a couple of API additions in this area.

I don't think anything in freebob uses the iso IO stuff - we either use
async read/write for register modifications or iso streaming for the actual
audio data.  Pieter and Daniel would be in a better position to comment on
this though since they are the ones who wrote the low-level management code
in freebob.

For freebob the iso streaming provided by libraw1394 is probably the most
critical part - it is the method by which audio data is transmitted between
the PC and the interface.  IMHO the API used for sending async
quadlets/blocks is less critical since we only use those for command/setup
and I would expect any change to more or less amount to the replacement of
one function call with another.  However, the structure of freebob's iso
handling functions is (obviously) based around the current iso API provided
by libraw1394, and this impacts details like how audio clock synchronisation
is dealt with.  Getting sync and timing right has apparently been quite a
challenge (ask Pieter for the details).  If a future iso stream API operated
on a completely different paradigm it would be a lot of work to rewrite
freebob to support this - and we're all fairly busy as it is.  If on the
other hand the necessary changes were minor then that could certainly be
accommodated.

> Which brings us back to the libraw1394 iso API additions I mentioned
> above.  The iso transmit feature of the new stack allows you to submit
> a few quadlets of payload header along with a pointer to a payload in
> an mmap()'ed buffer.  This part is actually done now, you can take a
> look at a small userspace example here:
>=20
> http://gitweb.freedesktop.org/?p=3Dusers/krh/juju.git;a=3Dblob;h=3D66d8e4=
8198b5c696e2a19530f880e193a23ca36d;hb=3D45109ecc09126bec101e02b6be8433701a2=
2e682;f=3Dtest/test-cdev.c
>=20
> check out the send_iso() function.  Bear in mind that this code uses
> the iotctl interface directly and thus looks somewhat complex.

libraw1394 currently provides a callback interface for iso transport.  This
fits very well with the structure of many applications including freebob
(which itself is heavily influenced by the requirements of JACK).  What's
not clear from the brief look I had at the example code is whether the new
stack would support the callback model easily.  Presumedly you will support
poll()/select() on the descriptor which would allow a userspace library
(libraw1394's effective replacement) to implement callbacks.

> thanks for the feedback,

No problem.

Regards
  jonathan



