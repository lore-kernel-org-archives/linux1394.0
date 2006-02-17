Message-ID: <43F59D0A.5050406@papillon.ru>
From: Rumjantsev Egor <rumjantsev@papillon.ru>
MIME-Version: 1.0
Subject: Re: firewire driver development
References: <43E9F260.808@papillon.ru> <43F3630F.5020206@s5r6.in-berlin.de> <43F57989.9040805@papillon.ru> <200602170839.55547.mhaenel@baumeroptronic.de>
In-Reply-To: <200602170839.55547.mhaenel@baumeroptronic.de>
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Fri Feb 17 01:59:06 2006
Content-Type: text/plain; charset="KOI8-R"; format=flowed
Content-Transfer-Encoding: quoted-printable
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Matthias Haenel <mhaenel@baumeroptronic.de>
Cc: linux1394-devel@lists.sourceforge.net

Matthias Haenel =D0=C9=DB=C5=D4:
> Hi Egor,
>
>=20=20=20
>> Is there limitation on amount of data which transferred  via FireWire
>> bus for one moment. I mean that ohci1394 driver has its own buffers for
>> DMA transfer in dma_rcv_ctx and what happen if this buffers overflow?
>> It's possible because the amount of the data which my device sent  was
>> big enough  -  about 2 MBytes. May be i should split my data transfer
>> and try to send much less amount of data?
>>=20=20=20=20=20
> You have to split your data for S400 maximal in 4096 Bytes. If the OHCI=20
> controller has a buffer overflow nothing happens and interrupt is thrown =
and=20
> you will lose data. If you need ensured data transfer you will need=20
> asynchronous transfer or you will need to write your own crc checking in =
a=20
> higher level protocol.
>=20=20=20
Unfortunately  i  used not  really correct term  when i've told about=20
DMA transfer i meant in my mind exactly asynchronous transfer of data.=20
And as i understand my system crashed at the moment of beginning of=20
transfer.  That thing  isn't clear for me. I wrote all necessary=20
handlers and did all necessary calls of functions. I switch on the=20
output of debug messages IEEE1394 subsystem in kernel but unfortunately=20=
=20
no one messages wasn't appeared in the moment of beginning of transfer=20
as my system was crashed. Is there any possibility to transfer more than=20
4KB of data in async transfer mode ? I haven't had possibility to change=20
firmware in my hardware device. We tried  to use  libraw1394 library and=20
we can transfer such amount of data (about 2 MB video data) and i thing=20
that in my driver without libraw1394 and raw1394 there is such=20
possibility. The most thing interesting me  that how can i trace the=20
transfer process - may be i wrote something not correctly but as my=20
system crashed in the moment of transfer i couldn't find out what the=20
reason of crash.

--=20
Egor Rumjantsev




