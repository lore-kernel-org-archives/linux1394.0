Subject: Re: a userspace ioctl dilemna
From: Dan Dennedy <dan@dennedy.org>
In-Reply-To: <3FFDD4BF.6050204@bitplanet.net>
References: <1073511349.8161.21.camel@kino.dennedy.org>
	 <20040107214213.GA22832@codepoet.org>
	 <1073514031.8155.50.camel@kino.dennedy.org>
	 <20040107222641.GA23648@codepoet.org>  <3FFC8BF5.3080602@bitplanet.net>
	 <1073516686.8157.74.camel@kino.dennedy.org>
	 <3FFC9482.9010005@bitplanet.net>
	 <1073519739.8157.97.camel@kino.dennedy.org>
	 <3FFDCA8C.1040608@bitplanet.net>
	 <1073597470.8157.284.camel@kino.dennedy.org>
	 <3FFDD4BF.6050204@bitplanet.net>
Message-Id: <1073610083.8157.320.camel@kino.dennedy.org>
Mime-Version: 1.0
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Thu Jan  8 17:03:30 2004
Content-Type: text/plain; charset="iso-8859-1"
Content-Transfer-Encoding: quoted-printable
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Kristian =?ISO-8859-1?Q?H=F8gsberg?= <krh@bitplanet.net>
Cc: andersen@codepoet.org, Linux1394-Devel <linux1394-devel@lists.sourceforge.net>

On Thu, 2004-01-08 at 17:07, Kristian H=F8gsberg wrote:

> Sounds good, I think we should have phased out video1394 long ago.  What=
=20
> do you think the timeframe is for removing video1394 and dv1394
> entirely from the kernel in favour of the raw1394_iso api? amdtp could
> probably be removed today, I don't think there are any users :-)

In the coming months, I will work on adding raw1394_iso support to all
of the DV apps I work on. Also, I need to try to use it with Digital
Camera for libdc1394. The industrial users of this lib are requiring a
timestamp at the beginning of the filling of a frame (using sync bit)
rather than at the end like it is today in video1394. So, that might be
an interface change. I do not believe the time of the callback is
sufficiently accurate.

After that people can start adopting it marking the start of a phase-in
period as software propogates through distribution releases. Meanwhile,
the legacy dv1394 and video1394 can phase out allowing time to work out
bugs and to prove confidence in the new approach. So, I think that may
take up to a year until I can say newly released versions of
applications contain no code for legacy modules. However, in less than a
year perhaps linux1394 can drop the modules because of the time it takes
for new code to be included in new kernel releases and subsequently in
distribution releases. My only hesitation is that some users will grab a
current snapshot to apply to their kernel.

Inevitably, we will get the perspective "But it works, why can you not
just let it continue to exist as is? I am still using kernel 2.4.13, and
now the new release of your application does not work for me."=20

Also, with V4L2 capabilities (it already has an identifier for DV
format), perhaps we should be providing modules with that interface.
There is always plenty to do. I am willing to be paid to do it ;-)





