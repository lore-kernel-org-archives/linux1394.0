Message-ID: <4001A5BA.3030509@bitplanet.net>
From: =?ISO-8859-1?Q?Kristian_H=F8gsberg?= <krh@bitplanet.net>
MIME-Version: 1.0
Subject: Re: a userspace ioctl dilemna
References: <009601c3d668$d97433c0$ebfea8c0@Quassia>
In-Reply-To: <009601c3d668$d97433c0$ebfea8c0@Quassia>
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Sun Jan 11 11:37:03 2004
Content-Type: text/plain; charset="ISO-8859-1"; format=flowed
Content-Transfer-Encoding: quoted-printable
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Kurt Konolige <konolige@AI.SRI.COM>
Cc: 'Linux1394-Devel' <linux1394-devel@lists.sourceforge.net>

Kurt Konolige wrote:
> I hope video1394 won't be replaced, since a lot of folks depend on it.  It
> could be that the new raw1394 interface can replace it, but please let fo=
lks
> try to migrate their applications first.  When I last tried raw1394 some =
six
> months back, it definitely wasn't a replacement.

Was this Dan's new raw1394_iso API?  If so, what did it lack?  The=20
problem is that we have all these ad-hoc iso APIs: the original raw1394=20
api, video1394, dv1394, amdtp, and the new raw1394 iso API.  We need to=20
deprecate some of this instead of just adding new APIs on top.  The=20
intention is that the new raw1394 iso api should be able to satisfy all=20
streaming applications.

Kristian

> Cheers --Kurt
>=20
> -----Original Message-----
> From: linux1394-devel-admin@lists.sourceforge.net
> [mailto:linux1394-devel-admin@lists.sourceforge.net] On Behalf Of Kristian
> H=F8gsberg
> Sent: Thursday, January 08, 2004 2:08 PM
> To: Dan Dennedy
> Cc: andersen@codepoet.org; Linux1394-Devel
> Subject: Re: a userspace ioctl dilemna
>=20
> Dan Dennedy wrote:
>=20
>>On Thu, 2004-01-08 at 16:24, Kristian H=F8gsberg wrote:
>=20
>=20
> ...
>=20
>=20
>>>No trouble, it took me 10 minutes to write that patch.  I see from=20
>>>your other mail that you got it working anyway, but I think we=20
>>>should apply the patch even so, as it uses the _IOW define=20
>>>correctly.  Would it be a problem for you if the ioctl number=20
>>>changes from 2.6.0 to 2.6.1?
>>
>>Yes, my problem is more a change management one. I may just deprecate
>>usage of video1394 for DV transmission throughout my apps and simply
>>say for kernel 2.6.0+ you must use dv1394 or the new raw1394_iso api
>>once its interface has settled--I think it is for transmission, but
>>maybe only very recently for reception. I would say, in perhaps a
>>year, I am comfortable with using raw1394_iso exclusively for all new
>>versions of my apps.
>=20
>=20
> Sounds good, I think we should have phased out video1394 long ago.  What=
=20
> do you think the timeframe is for removing video1394 and dv1394
> entirely from the kernel in favour of the raw1394_iso api? amdtp could
> probably be removed today, I don't think there are any users :-)
>=20
> Kristian




