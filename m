Message-ID: <41953E80.8050707@s5r6.in-berlin.de>
From: Stefan Richter <stefanr@s5r6.in-berlin.de>
Reply-To: linux1394-devel@lists.sourceforge.net
MIME-Version: 1.0
Subject: Re: about the maximum data packet size
References: <200411121059.iACAxtF18448@netlx014.civ.utwente.nl>
In-Reply-To: <200411121059.iACAxtF18448@netlx014.civ.utwente.nl>
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Fri Nov 12 14:51:12 2004
Content-Type: text/plain; charset="ISO-8859-1"; format=flowed
Content-Transfer-Encoding: quoted-printable
List-Id: <linux1394-devel.lists.sourceforge.net>
To: linux1394-devel@lists.sourceforge.net

Zhang Yuchen wrote:
> in the 1394 standard, it says when the speed is 100mb/s, the max asyn. da=
ta
> packet size is 512 bytes. How is it calculated? See, if one packet has to
 > be transmitted in one time slot (125us), and the time for asyn. is 25us.

25 =B5s per isochronous cycle is simply the *average* minimum time that is=
=20
spared for asynchronous transactions. The time that is actually spent in=20
asynchronous traffic may be more or less than that.

An async packet with maximum payload has a size of (512 + 24)*8 =3D 4288=20
bits. An arbitration reset gap + data prefix + packet + data end signal=20
+ ack gap + data prefix + ack packet + data end signal + subaction gap=20
before next cycle start packet uses up to
21.0 + ~0.1 + 4288/98.3 + ~0.2 + ~0.1 + ~0.1 + 8/98.3 + ~0.2 + 10.5 =3D 76=
=B5s.
(98.3 Mbit/s is the base bit rate, i.e. ~100 Mbit/s. Arbitration reset=20
gaps and subaction gaps may be much shorter under certain conditions.)=20
So you are right, this does not fit into the minimum reserved async=20
bandwidth.

The solution is that the duration of iso cycles is flexible. The 125=B5s=20
are only an average. If async traffic causes one iso cycle to be longer=20
than that, no problem. The cycle master "takes note" and will make the=20
next cycle shorter.

The delay between the time when a cycle start packet is due and the time=20
it is actually sent can be read from a data field of each cycle start=20
packet. This enables all PHYs to stay synchronized despite the=20
unpredictable duration of iso cycles.

The maximum payload of asynchronous packets (512 Bytes at S100 and so=20
on) is simply a compromise between asynchronous bus performance and=20
isochronous cycle skew.
--=20
Stefan Richter
-=3D=3D=3D=3D=3D-=3D-=3D-- =3D-=3D=3D -=3D=3D--
http://arcgraph.de/sr/




