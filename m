Message-ID: <4638EC24.2020703@redhat.com>
Date: Wed, 02 May 2007 15:53:08 -0400
From: =?UTF-8?B?S3Jpc3RpYW4gSMO4Z3NiZXJn?= <krh@redhat.com>
MIME-Version: 1.0
Subject: Re: [git pull] New firewire stack
References: <4637A29F.6070302@redhat.com> <20070502122147.GA31215@suse.de>
In-Reply-To: <20070502122147.GA31215@suse.de>
Content-Type: text/plain; charset="utf-8"; format=flowed
Content-Transfer-Encoding: quoted-printable
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Olaf Hering <olh@suse.de>
Cc: Andrew Morton <akpm@linux-foundation.org>, Stefan Richter <stefanr@s5r6.in-berlin.de>, Linus Torvalds <torvalds@linux-foundation.org>, LKML <linux-kernel@vger.kernel.org>, linux1394-devel <linux1394-devel@lists.sourceforge.net>

Olaf Hering wrote:
> On Tue, May 01, Kristian H=C3=B8gsberg wrote:
>=20
>>   drivers/firewire/Kconfig          |   60 ++
>=20
> NACK.
> Upgrade the current drivers/ieee1394/ with the new code, and keep all
> existing module names.

What's your reasoning here?  Having different module names allows people to=
=20
compile both stacks and switch between them as they wish.

Another point in favour of different module names is that the new stack=20
doesn't actually provide the same user space interfaces as the old stack.=20
Basically, no applications use the raw kernel interfaces and the new stack =
is=20
only compatible at the library level.  In the light of this, I think it's f=
air=20
to change the module names.

As for putting the new stack in drivers/ieee1394 - I don't know, I think it=
=20
makes sense to keep the new stack in it's own directory.  If it's a deal=20
breaker for inclusion, let's talk about moving it, but it would be nice if =
you=20
could elaborate just a little bit beyond "NACK".

thanks,
Kristian





