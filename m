Message-ID: <3FE72BE9.4020309@bitplanet.net>
From: =?ISO-8859-1?Q?Kristian_H=F8gsberg?= <krh@bitplanet.net>
MIME-Version: 1.0
Subject: Re: Estimating bus load
References: <1071937252.8249.8.camel@spiff> <3FE62A20.3080000@bitplanet.net>	 <1072086835.376.38.camel@spiff>  <3FE71459.1030301@bitplanet.net> <1072111690.375.27.camel@spiff>
In-Reply-To: <1072111690.375.27.camel@spiff>
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Mon Dec 22 09:38:03 2003
Content-Type: text/plain; charset="ISO-8859-1"; format=flowed
Content-Transfer-Encoding: quoted-printable
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Damien Douxchamps <d.douxchamps@tele.ucl.ac.be>
Cc: linux 1394 development list <linux1394-devel@lists.sourceforge.net>, libdc1394-devel <libdc1394-devel@lists.sourceforge.net>

Damien Douxchamps wrote:
> Hi Kristian,
>=20
> On Mon, 2003-12-22 at 16:57, Kristian H=F8gsberg wrote:
>=20
>>>>You could just read out the contents of the BANDWIDTH_AVAILABLE=20
>>>>register.  It is offset 0xfffff0000220 at the IRM node.  The contents o=
f=20
>>>>this register gives the amount of remaining bandwidth on the bus,=20
>>>>measured in bandwith units.  A bandwidth unit is the time it takes to=20
>>>>send a quadlet at S1600 - for example, sending 11 quadlets at S400=20
>>>>requires 11 * 4 bandwidth units.  Of course, this only works if the=20
>>>>applications that initiate isochronous streams allocate bandwidth as=20
>>>>required.
>>>
>>>Interesting way to do it, but the IRM keeps its 0x1333 (4915) value at
>>>all times...?
>>
>>The BANDWIDTH_AVAILABLE register isn't updated automatically; it is a
>>requirement that applications allocate necessary bandwidth prior to
>>initiating isochronous traffic.  This is done by performing a
>>compare-swap lock transaction against the IRM: 1) read out the contents
>>of the BANDWIDTH_AVAILABLE register, 2) compute new value for the
>>register by subtracting desired amount of bandwidth, 3) send
>>compare-swap lock transaction to IRM to update value, 4) verify that the
>>transcation succeeded and that the returned old value equals the value
>>originally read from the IRM.  If all this succeeds, you have set aside
>>the required bandwith and can start streaming (provided you have
>>allocated an isochronous channel).  When you have finished streaming you
>>deallocate the bandwith in the same way.
>>
>>When all streaming applications obey this protocol, the
>>BANDWIDTH_AVAILABLE will reflect the remaining bandwidth on the bus at
>>any time.
>=20
>=20
> OK, well that's something we'll have to add to libdc1394...

Yeah, it's not too complicated, raw1394 has a function to get the IRM=20
node id, and then it's just a read quadlet call and a lock call.  One=20
thing I didn't mention is that on bus resets the BANDWIDTH_AVAILABLE=20
register is reset to 0x1333, so you should reestablish the allocation=20
from a bus reset callback handler.

>>The only things that matter for calculating the bus load is the maximum
>>possible isochronous packet size and the transmission speed.  I'm not
>>familiar with Format_7, but if the packet payload is 3440 bytes then the
>>packet size is 430 quadlets + 3 quadlets (isochronous header + 2 CRC32s)
>>=3D 433 quadlets. At S400, that amounts to 4 * 433 =3D 1732 bandwidth uni=
ts,
>>which you must allocate from the IRM using the mechanism described above.
>=20
> <newbie>
>=20
> 1) I guess the size is 860+3, not 430+3 (3440/4=3D860). Right? ;-)

Uh, right :-)

> 2) Is it true that if I start an isochronous transmission the device
> must send a packet at every 125us cycle? Or it just _might_ send a
> packet so I have to book the whole bandwidth anyway?

True, the device must send a packet every isochronous cycle.  If it has=20
no data to send it can send an empty packet (ie. only headers and CRCs),=20
but it must transmit every cycle.  The bandwidth allocated must=20
correspond to the largest packet it will transmit, so when the device=20
transmits an empty packet, that bandwidth is essentially wasted.

Kristian



