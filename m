Date: Sat, 15 Feb 2014 18:17:26 +0100
From: Stefan Richter <stefanr@s5r6.in-berlin.de>
Subject: Re: libraw1394 send and recv data
Message-ID: <20140215181726.552d938c@stein>
In-Reply-To: <35e1c439.98e4.144243d230d.Coremail.gzucr@163.com>
References: <35e1c439.98e4.144243d230d.Coremail.gzucr@163.com>
Mime-Version: 1.0
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
List-Id: <linux1394-devel.lists.sourceforge.net>
To: freecr <gzucr@163.com>
Cc: linux1394-devel@lists.sourceforge.net

On Feb 12 freecr wrote:
>  dear author=EF=BC=9A
>       I want use libraw1394 to send and receive files at the same time.
>       my hardware is:
>      1)two PCs,each PC has a 1394 pci card,TI chips. redhat linux 5.5 64b=
it
>      2)use a 1394 cable(6 pin same size each side) connect two PC'1394 ca=
rd.
>      I write a program has two thread,one thread send file to other side,
>      other thread receive data from other side.two thread all defined NEW
>      seperate 1394 handle.the program are running in the two PCs.
>    send data I use raw1394_iso_xmit_write()
>    recv data I use callback func iso_handler
>      when I run the program in the two PCs,then I use the program send and
>      receive files.at the same time each side, recv thread blocked, set
>      speed to 100, alse blocked.
>      but if one side only send ,other side only receive ,files send and
>      receive success.
>      so can you help me ? dose libraw1394. support send & recv at the same
>      time? if support ,how to use the correct API?thanks.
>    sinserely
>=20=20=20=20=20=20=20=20=20=20=20
>     chenrui
> 2014-2-12

Multiple isochronous streams, including mixed transmission and reception,
is supposed to work.  There needs to be a separate raw1394handle_t handle
instance for each stream though (which you have indeed, if I am
understanding correctly).

libffado, which implements FireWire audio drivers on top of libraw1394,
does actually transmit and receive simultaneously.  It maintains one
transmission stream + one reception stream + asynchronous traffic for
control and status for each audio device.  This is known to work with one,
two, or three audio devices on the same bus simultaneously (i.e. two,
four, or six isochronous streams at the same time, respectively).

Many FireWire controllers have difficulties to handle this kind of
workload, but most Texas Instruments controllers work very well for this.
--=20
Stefan Richter
-=3D=3D=3D=3D=3D-=3D=3D=3D=3D- --=3D- -=3D=3D=3D=3D
http://arcgraph.de/sr/



