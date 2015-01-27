Message-ID: <54C7AA1E.4040900@sakamocchi.jp>
Date: Wed, 28 Jan 2015 00:09:18 +0900
From: Takashi Sakamoto <o-takashi@sakamocchi.jp>
MIME-Version: 1.0
Subject: Re: [PATCH 13/13] libhinawa: add sample scripts
References: <1422185674-16431-1-git-send-email-o-takashi@sakamocchi.jp>
	<1422185674-16431-14-git-send-email-o-takashi@sakamocchi.jp>
	<54C4DE43.1050105@gmail.com>
In-Reply-To: <54C4DE43.1050105@gmail.com>
Content-Type: text/plain; charset="windows-1252"
Content-Transfer-Encoding: quoted-printable
List-Id: <linux1394-devel.lists.sourceforge.net>
To: "Alexander E. Patrakov" <patrakov@gmail.com>, clemens@ladisch.de, tiwai@suse.de, perex@perex.cz
Cc: alsa-devel@alsa-project.org, linux1394-devel@lists.sourceforge.net, ffado-devel@lists.sf.net

Hi Alexander,

On Jan 25 2014 21:14, Alexander E. Patrakov wrote:
> 25.01.2015 16:34, Takashi Sakamoto wrote:
>> +from array import array
>> +
>> +# helper function
>> +def get_array():
>> +    # The width with 'L' parameter is depending on environment.
>> +    arr =3D array('L')
>> +    if arr.itemsize is not 4:
>> +        arr =3D array('I')
>> +    return arr
>=20
>=20
> If you insist on using arrays, then please add an assertion that you
> have actually got an array with itemsize 4 at the end.

Thanks for your comment. Certainly, I should put assersion to the
function for guarantee to return 32bit array.

> But, if I were you, I'd go with the "ctypes" module instead, if it
> works. Here is how you get a fixed-size (in the example, 10 elements)
> array with signed 4-byte elements:
>=20
> from ctypes import *
> TenInts =3D c_int32 * 10
> ii =3D TenInts()
>=20
> The result supports buffer protocol.

I didn't realize this way, thank you.

But I'm too lazy to like fixed size of array. With the array module, I
can expand the length of array automatically, like:

{{{
from array import array
arr =3D array('L')
arr.append(1)
arr.append(2)
...
arr.append("Aaargh, how large number!")
}}}

Do you know the ways for flexible length in ctype array?


Regards

Takashi Sakamoto




