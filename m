Subject: Re: a userspace ioctl dilemna
From: Dan Dennedy <dan@dennedy.org>
In-Reply-To: <3FFC9482.9010005@bitplanet.net>
References: <1073511349.8161.21.camel@kino.dennedy.org>
	 <20040107214213.GA22832@codepoet.org>
	 <1073514031.8155.50.camel@kino.dennedy.org>
	 <20040107222641.GA23648@codepoet.org>  <3FFC8BF5.3080602@bitplanet.net>
	 <1073516686.8157.74.camel@kino.dennedy.org>
	 <3FFC9482.9010005@bitplanet.net>
Message-Id: <1073519739.8157.97.camel@kino.dennedy.org>
Mime-Version: 1.0
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Wed Jan  7 15:56:02 2004
Content-Type: text/plain; charset="iso-8859-1"
Content-Transfer-Encoding: quoted-printable
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Kristian =?ISO-8859-1?Q?H=F8gsberg?= <krh@bitplanet.net>
Cc: andersen@codepoet.org, Linux1394-Devel <linux1394-devel@lists.sourceforge.net>

On Wed, 2004-01-07 at 18:21, Kristian H=F8gsberg wrote:

> I just looked at the VIDEO1394_TALK_QUEUE_BUFFER code and it only really=
=20
> needs to use the struct video1394_queue_variable of the two structs.=20
> The attached (untested) patch make this more clear, and if the binary=20
> compatibility issue is not relevant, I think this is the best solution.
>=20

Thanks, I am sorry that you went to that trouble :-/. I am not looking
for a solution that requires a change in the kernel source. The idea was
to make a change in the userspace code that would be compatible with
kernels 2.4.21+ as well as 2.6 since that is when the new IOC numbers
were introduced. It works for video1394 reception and dv1394 both ways.=20





