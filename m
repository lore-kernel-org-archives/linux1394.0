Subject: Re: a userspace ioctl dilemna
From: Dan Dennedy <dan@dennedy.org>
In-Reply-To: <3FFDCA8C.1040608@bitplanet.net>
References: <1073511349.8161.21.camel@kino.dennedy.org>
	 <20040107214213.GA22832@codepoet.org>
	 <1073514031.8155.50.camel@kino.dennedy.org>
	 <20040107222641.GA23648@codepoet.org>  <3FFC8BF5.3080602@bitplanet.net>
	 <1073516686.8157.74.camel@kino.dennedy.org>
	 <3FFC9482.9010005@bitplanet.net>
	 <1073519739.8157.97.camel@kino.dennedy.org>
	 <3FFDCA8C.1040608@bitplanet.net>
Message-Id: <1073597470.8157.284.camel@kino.dennedy.org>
Mime-Version: 1.0
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Thu Jan  8 13:32:02 2004
Content-Type: text/plain; charset="iso-8859-1"
Content-Transfer-Encoding: quoted-printable
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Kristian =?ISO-8859-1?Q?H=F8gsberg?= <krh@bitplanet.net>
Cc: andersen@codepoet.org, Linux1394-Devel <linux1394-devel@lists.sourceforge.net>

On Thu, 2004-01-08 at 16:24, Kristian H=F8gsberg wrote:
> Dan Dennedy wrote:
> > On Wed, 2004-01-07 at 18:21, Kristian H=F8gsberg wrote:
> >=20
> >>I just looked at the VIDEO1394_TALK_QUEUE_BUFFER code and it only reall=
y=20
> >>needs to use the struct video1394_queue_variable of the two structs.=20
> >>The attached (untested) patch make this more clear, and if the binary=20
> >>compatibility issue is not relevant, I think this is the best solution.
> >=20
> > Thanks, I am sorry that you went to that trouble :-/. I am not looking
> > for a solution that requires a change in the kernel source. The idea was
> > to make a change in the userspace code that would be compatible with
> > kernels 2.4.21+ as well as 2.6 since that is when the new IOC numbers
> > were introduced. It works for video1394 reception and dv1394 both ways.=
=20
>=20
> No trouble, it took me 10 minutes to write that patch.  I see from your=20
> other mail that you got it working anyway, but I think we should apply=20
> the patch even so, as it uses the _IOW define correctly.  Would it be a=20
> problem for you if the ioctl number changes from 2.6.0 to 2.6.1?

Yes, my problem is more a change management one. I may just deprecate
usage of video1394 for DV transmission throughout my apps and simply say
for kernel 2.6.0+ you must use dv1394 or the new raw1394_iso api once
its interface has settled--I think it is for transmission, but maybe
only very recently for reception. I would say, in perhaps a year, I am
comfortable with using raw1394_iso exclusively for all new versions of
my apps.





