Message-ID: <4192AB83.90609@s5r6.in-berlin.de>
From: Stefan Richter <stefanr@s5r6.in-berlin.de>
Reply-To: linux1394-devel@lists.sourceforge.net
MIME-Version: 1.0
Subject: Re: Question about service period
References: <20041104081046.17961.qmail@web17508.mail.tpe.yahoo.com> <418D7683.206@s5r6.in-berlin.de>
In-Reply-To: <418D7683.206@s5r6.in-berlin.de>
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Wed Nov 10 16:00:02 2004
Content-Type: text/plain; charset="UTF-8"; format=flowed
Content-Transfer-Encoding: quoted-printable
List-Id: <linux1394-devel.lists.sourceforge.net>
To: linux1394-devel@lists.sourceforge.net

On 2004-11-07 I wrote:
> alexjoyee wrote:
>>  (1) What is service period of the 1394 Isochronous
>>  devices?? Do the ISO-devices need to be service every
>>   frame or it can be served with other period???=20=20=20=20
>=20
> Do you mean isochronous reception? Or transmission?
> AFAIU it is the programmer's choice of a buffer size. I.e. use a bigger=20
> buffer for less interrupts to service but with the drawback of higher=20
> latency. [...] Maybe a look into the OHCI spec would also help a bit.

On 2004-11-10 alexjoyee wrote to me:
| In the question (1), what is different of the service period of the
| isochronous reception? Or transmission ? Do we have to transfer or
| receive packet every frame ?? If the bus bandwidth enough, for
| example, can we transfer two packets in two of the three frames ??

Alex,
I am not a 1394 programmer. In fact I am not even a 1394/iso user.=20
Better discuss this on the list than by p-mail.

Obviously I misunderstood your question. But I am still not sure where=20
you are getting at. Do you mean by "frame" an iso cycle, i.e. the 125 =C2=
=B5s=20
interval for transmissions of isochronous packets?

Regarding iso transmission: IEEE 1394 does of course *not* demand that=20
iso packets are sent in every interval. However the programming of the=20
link hardware and capabilities of drivers and libraries is another=20
matter. This is beyond my knowledge; perhaps another linux1394-devel=20
subscriber can answer this. Please look also into (a) the OHCI spec and=20
(b) libraw1394 docs and examples for an answer.

Regarding iso reception: The link chip will simply push incoming packets=20
into assigned buffers as long as buffers are available. This is=20
basically independend from iso cycles. When all buffers are filled, an=20
according event code is set in a register and new packets will be=20
dropped. (Or old packets will be overwritten. Again, maybe someone else=20
knows the correct answer or you find it in the OHCI spec. I think new=20
packets are dropped.)

| In the specification, it just said that a node only can tranfer one
| packet each frame,

Do you refer to the iso cycle and to fairness intervals? If yes you are=20
only right for asynchronous transactions (to be precise, only for fair=20
arbitration). Each node can send as many iso packets within a single iso=20
cycle as it has channels allocated. Applications which compete for iso=20
bandwidth just have to allocate channels and bandwidth like I described=20
in the previous post.

Note that a node with OHCI link can only transmit on as many channels as=20
iso transmit DMA contexts are implemented in the link.

| but it don't tell us if we have to transfer each frame for ISO-device.
| I would like to do bus bandwith managemnet and do bus scheduling. If
| we don't need to transfer the ISO packets each frame,

As mentioned, it is not forbidden at all (but may be impracticable) to=20
intermit iso streams. However you can also send iso packets without=20
payload. (Data_length is 0 and only the two header quadlets go over the=20
bus.) In the end, iso bandwidth utilization depends on payload size...=20
of which the minimum is 0.

| we can let the high priority request transfer first.

So you would like to have a prioritized packet scheduler. Do you need=20
priorization globally for a bus or only locally on a single sending=20
node? In either case, I guess prioritized packet *sizing* is easier to=20
implement than prioritized packet *ordering*.
--=20
Stefan Richter
-=3D=3D=3D=3D=3D-=3D-=3D-- =3D-=3D=3D -=3D-=3D=3D
http://arcgraph.de/sr/



