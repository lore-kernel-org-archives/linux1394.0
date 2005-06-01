Content-class: urn:content-classes:message
MIME-Version: 1.0
Subject: RE: Libiec61883 seg fault
Message-ID: <4AFF08648F84D148980B76B49C334333185936@dlee05.ent.ti.com>
From: "Curran, Dominic" <dcurran@ti.com>
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Wed Jun  1 17:55:21 2005
Content-Type: text/plain; charset="us-ascii"
Content-Transfer-Encoding: quoted-printable
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Jim Westfall <jwestfall@surrealistic.net>
Cc: Linux 1394 Development <linux1394-devel@lists.sourceforge.net>

Jim, Thank you.=20
Used Xine to display stream. Excellent !
# test-mpeg2 -r 1 | xine stdin://mpeg2

Works very well !

However, still confused why I can't seem to debug the example code...
If I try:

# gdb .libs/plugreport
GNU gdb Red Hat Linux (6.1post-1.20040607.41rh)
...

(gdb) r
Starting program: /root/libiec61883-1.0.0/examples/.libs/plugreport
Reading symbols from shared object read from target memory...done.
Loaded system supplied DSO at 0xffffe000
/root/libiec61883-1.0.0/examples/.libs/plugreport: error while loading
shared libraries: libiec61883.so.0: cannot open shared object file: No
such file or directory
Program exited with code 0177.

Why can it not open the libiec61883 library ?
I see that the plugreport shell script file seems to be loading the
libraries it depends on, how can I do this while using GDB ?

I confess I'm no guru at this, so any help appreciated.=20
Thanks
dom


-----Original Message-----
From: Jim Westfall [mailto:jwestfall@surrealistic.net]=20
Sent: Wednesday, June 01, 2005 6:24 PM
To: Curran, Dominic
Cc: Linux 1394 Development
Subject: Re: Libiec61883 seg fault


do test-mpeg2 -r 1 > out.ts

its not very graceful about handling command line arguments and will=20
segfault if they arent right.

gdb is complaining because examples/test-mpeg2 is a shell script, which=20
ends up calling the real test-mpeg2 (examples/.libs/test-mpeg2).

jim

Curran, Dominic <dcurran@ti.com> wrote [06.01.05]:
>=20
> Hi
>=20
> I'm having some problems getting one of the libiec61883 examples to=20
> work.
>=20
> plugreport works OK, but when I try test-mpeg2 then I get a seg fault.

> The commmand line I use is this:
>=20
> # test-mpeg2 -r1 > out.ts
>=20
> So I tried to debug it using gdb, but then GDB says its "not in=20
> executable format: File format not recognized".  Why does it say this=20
> ?
>=20
> GDB has the same file format complaint about the 'plugreport' example=20
> but that executes OK.
>=20
> I am trying to capture video from a Panasonic DVHS.
>=20
> My kernel is 2.6.11.10.
> I am using libiec61883 1.0.0  &  libraw1394 1.2.0.
>=20
> Thanks
> dom
>=20
>=20
> -------------------------------------------------------
> This SF.Net email is sponsored by Yahoo.
> Introducing Yahoo! Search Developer Network - Create apps using Yahoo!

> Search APIs Find out how you can build Yahoo! directly into your own=20
> Applications - visit=20
>
http://developer.yahoo.net/?fr__________________________________________
_____
> mailing list linux1394-devel@lists.sourceforge.net
> https://lists.sourceforge.net/lists/listinfo/linux1394-devel



