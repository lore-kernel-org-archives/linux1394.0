From: Parag Warudkar <kernel-stuff@comcast.net>
Subject: Re: [PATCH] ohci1394: dma_pool_destroy while in_atomic() && irqs_disabled()
References: <1108740772.4588.3.camel@kino.dennedy.org> <200502181042.47404.kernel-stuff@comcast.net> <20050219063632.GE9231@conscoop.ottawa.on.ca>
In-Reply-To: <20050219063632.GE9231@conscoop.ottawa.on.ca>
MIME-Version: 1.0
Message-Id: <200502191006.21076.kernel-stuff@comcast.net>
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Sat Feb 19 07:07:31 2005
Content-Type: text/plain; charset="iso-8859-1"
Content-Transfer-Encoding: quoted-printable
Content-Disposition: inline
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Jody McIntyre <scjody@modernduck.com>
Cc: Dan Dennedy <dan@dennedy.org>, Andrew Morton <akpm@osdl.org>, linux-kernel@vger.kernel.org, Linux1394-Devel <linux1394-devel@lists.sourceforge.net>

On Saturday 19 February 2005 01:36 am, Jody McIntyre wrote:
> I disagree because the impact of this bug is small. =A0How often do you s=
tart
> an ISO receive? =A0If you think it needs to be fixed urgently, please
> explain why - maybe I'm just missing somethnig.
>

I have to agree that the impact is small even for the people using ISO recv=
 -=20
I happen to use it quite frequently and it hasn't locked up on me yet. So I=
=20
certainly don't need it fixed atm. It's just the "dmesg annoyance" if you=20
will, to deal with :) !

> I'm not sure, but I looked through the code and it seems to allocate:
> =A0- 16 buffers of 2x PAGE_SIZE (=3D 131072 on i386)
> =A0- 16 buffers of PAGE_SIZE (=3D 65536 on i386)
> =A0- various other smaller structures.

OTOH, if it allocates so much of memory while irqs disabled and holding loc=
ks,=20
isn't there a  good chance for the allocator to sleep and things to go wron=
g?

Parag=20



