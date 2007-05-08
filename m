Message-ID: <4640B7DF.60005@redhat.com>
Date: Tue, 08 May 2007 13:48:15 -0400
From: =?ISO-8859-15?Q?Kristian_H=F8gsberg?= <krh@redhat.com>
MIME-Version: 1.0
Subject: Re: [PATCH 01/10] Add CRC ITU-T v.41 algorithm.
References: <11785844193341-git-send-email-krh@redhat.com>
	<200705081022.18966.IvDoorn@gmail.com>
	<46406351.8050704@s5r6.in-berlin.de>
In-Reply-To: <46406351.8050704@s5r6.in-berlin.de>
Content-Type: text/plain; charset="ISO-8859-15"; format=flowed
Content-Transfer-Encoding: quoted-printable
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Stefan Richter <stefanr@s5r6.in-berlin.de>
Cc: Ivo van Doorn <ivdoorn@gmail.com>, linux1394-devel <linux1394-devel@lists.sourceforge.net>

Stefan Richter wrote:
> Ivo van Doorn wrote:
>> On Tuesday 08 May 2007 02:33, Kristian H=F8gsberg wrote:
> ...
>>>  lib/Kconfig     |    8 ++++++
>>>  lib/Makefile    |    1 +
>>>  lib/crc-itu-t.c |   69 +++++++++++++++++++++++++++++++++++++++++++++++=
++++++++
>> This patch is missing the include/linux/crc-itu-t.h file,
>> that file would be useful when you want to use the crc-itu-t library. ;)
>=20
> I will pick it up from your posting, http://lkml.org/lkml/2006/6/12/137

Doh... thanks.

Kristian




