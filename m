Message-ID: <4001B50C.8070005@bitplanet.net>
From: =?ISO-8859-1?Q?Kristian_H=F8gsberg?= <krh@bitplanet.net>
MIME-Version: 1.0
Subject: Re: a userspace ioctl dilemna
References: <1073511349.8161.21.camel@kino.dennedy.org>	 <20040107214213.GA22832@codepoet.org>	 <1073514031.8155.50.camel@kino.dennedy.org>	 <20040107222641.GA23648@codepoet.org>  <3FFC8BF5.3080602@bitplanet.net>	 <1073516686.8157.74.camel@kino.dennedy.org>	 <3FFC9482.9010005@bitplanet.net>	 <1073519739.8157.97.camel@kino.dennedy.org>	 <3FFDCA8C.1040608@bitplanet.net>	 <1073597470.8157.284.camel@kino.dennedy.org>	 <3FFDD4BF.6050204@bitplanet.net> <1073610083.8157.320.camel@kino.dennedy.org>
In-Reply-To: <1073610083.8157.320.camel@kino.dennedy.org>
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Sun Jan 11 12:43:01 2004
Content-Type: text/plain; charset="iso-8859-1"; format=flowed
Content-Transfer-Encoding: quoted-printable
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Dan Dennedy <dan@dennedy.org>
Cc: Linux1394-Devel <linux1394-devel@lists.sourceforge.net>

Dan Dennedy wrote:
> On Thu, 2004-01-08 at 17:07, Kristian H=F8gsberg wrote:
>=20
>>Sounds good, I think we should have phased out video1394 long ago.  What=
=20
>>do you think the timeframe is for removing video1394 and dv1394
>>entirely from the kernel in favour of the raw1394_iso api? amdtp could
>>probably be removed today, I don't think there are any users :-)
>=20
> In the coming months, I will work on adding raw1394_iso support to all
> of the DV apps I work on. Also, I need to try to use it with Digital
> Camera for libdc1394. The industrial users of this lib are requiring a
> timestamp at the beginning of the filling of a frame (using sync bit)
> rather than at the end like it is today in video1394. So, that might be
> an interface change. I do not believe the time of the callback is
> sufficiently accurate.
>=20
> After that people can start adopting it marking the start of a phase-in
> period as software propogates through distribution releases. Meanwhile,
> the legacy dv1394 and video1394 can phase out allowing time to work out
> bugs and to prove confidence in the new approach. So, I think that may
> take up to a year until I can say newly released versions of
> applications contain no code for legacy modules. However, in less than a
> year perhaps linux1394 can drop the modules because of the time it takes
> for new code to be included in new kernel releases and subsequently in
> distribution releases. My only hesitation is that some users will grab a
> current snapshot to apply to their kernel.

My idea was that we remove those drivers once we branch for 2.7, and=20
thus, 3.0 (I assume it'll be 3.0) will ship with only raw1394_iso.  I=20
think this aligns pretty well with your roadmap. Then 2.6 then becomes=20
the transition period, which should be long enough.

Maybe we could remove the old raw1394 API earlier?  This API is the=20
cause of some hacks and special cases in ohci1394 that I'd like to remove.

> Inevitably, we will get the perspective "But it works, why can you not
> just let it continue to exist as is? I am still using kernel 2.4.13, and
> now the new release of your application does not work for me."=20

Applications can choose to still support older kernels for a while, but=20
of course you'll want to remove legacy streaming support eventually.=20
It's an application descision, but I think it'll be easier to argue if=20
we piggy-bag the removal on a major kernel release.

> Also, with V4L2 capabilities (it already has an identifier for DV
> format), perhaps we should be providing modules with that interface.
> There is always plenty to do. I am willing to be paid to do it ;-)

I though there was a userspace loopback driver, so you could write a=20
userspace driver and then it would show up as a V4L2 device...

Kristian



