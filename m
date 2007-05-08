Message-ID: <4640B83C.4020808@redhat.com>
Date: Tue, 08 May 2007 13:49:48 -0400
From: =?ISO-8859-1?Q?Kristian_H=F8gsberg?= <krh@redhat.com>
MIME-Version: 1.0
Subject: Re: [PATCH 03/10] Clean up comment style.
References: <11785844193341-git-send-email-krh@redhat.com>
	<11785844243307-git-send-email-krh@redhat.com>
	<11785844252147-git-send-email-krh@redhat.com>
	<464069A4.9000406@s5r6.in-berlin.de>
In-Reply-To: <464069A4.9000406@s5r6.in-berlin.de>
Content-Type: text/plain; charset="ISO-8859-1"; format=flowed
Content-Transfer-Encoding: quoted-printable
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Stefan Richter <stefanr@s5r6.in-berlin.de>
Cc: linux1394-devel <linux1394-devel@lists.sourceforge.net>

Stefan Richter wrote:
> Kristian H=F8gsberg wrote:
>> --- a/drivers/firewire/fw-sbp2.c
>> +++ b/drivers/firewire/fw-sbp2.c
> ...
>> -/* The basic structure of this driver is based the old storage driver,
>> +/*
>> + * The basic structure of this driver is based the old storage driver,
>                                                 ^^^
>>   * drivers/ieee1394/sbp2.c, originally written by
>>   *     James Goodwin <jamesg@filanet.com>
>=20
> I will use this opportunity to insert an "on" there.
>=20
> BTW, I considered to send patches for the more trivial issues from the
> review in, but then I figured we would just step on each other's toes.

Yeah, most of this is small stuff anyway, I hope to fix the remaining issue=
s=20
today.

thanks,
Kristian




