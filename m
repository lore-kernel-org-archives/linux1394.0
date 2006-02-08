Message-ID: <43E9F546.1020602@papillon.ru>
From: Rumjantsev Egor <rumjantsev@papillon.ru>
MIME-Version: 1.0
Subject: Re: firewire driver development
References: <B24387D33D980A478A2BE113479D3D4644D393@SERVER-FILE-4>
In-Reply-To: <B24387D33D980A478A2BE113479D3D4644D393@SERVER-FILE-4>
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Wed Feb  8 05:47:07 2006
Content-Type: text/plain; charset="KOI8-R"; format=flowed
Content-Transfer-Encoding: quoted-printable
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Hanel Matthias <mhaenel@baumeroptronic.de>, linux1394-devel@lists.sourceforge.net

Hanel Matthias =D0=C9=DB=C5=D4:
> Hello Egor,
>
>=20=20=20
>> Please help me to solve some problems which appears in process of
>> developing of driver for my hardware. Kernel version is 2.4.29 and
>> hardware is ohci1394 compliance.
>> In init_module i called hpsb_register_highlevel,
>> ieee1394_register_chardev and hpsb_register_protocol functions. After
>> that in /proc/bus/ieee1394/devices my device was associated  with my
>> driver.  But i don't know how to communicate with my hardware. In
>> add_host function i receive pointer to hpsb_host structure and i see
>> that there are some nodes on the bus and their SelfId packets but i
>> don't understand how to get Config ROM of this devices. And one more
>> question is there ability to get Config ROM without making bus request ?
>> Also i'll be very grateful  for  some  examples code of such  drivers.
>> I write linux driver for the first time so sorry for my probably stupid
>> question.
>>=20=20=20=20=20
>
> There is actually not need for writing a new kernel mode driver itself.=20
> Take a look at raw1394 and libraw1394. These are almost everywhere availa=
ble
> and they provide a user mode interface to the 1394 subsystem. There is a
> good
> documentation for libraw1394: http://www.linux1394.org/doc/libraw1394/
>
> best regards
> Matthias
>
>=20=20=20
We tried to use this driver and library but our hardware worked=20
unstable. May be the firmware of this device isn't good or something=20
else. So we decided to write kernel driver.


--=20
Egor Rumjantsev




