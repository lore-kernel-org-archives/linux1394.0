From: Gene Heskett <gene.heskett@gmail.com>
Subject: Re: [git pull] New firewire stack
Date: Wed, 2 May 2007 09:56:59 -0400
References: <4637A29F.6070302@redhat.com> <20070502122147.GA31215@suse.de>
	<4638888B.4080908@s5r6.in-berlin.de>
In-Reply-To: <4638888B.4080908@s5r6.in-berlin.de>
MIME-Version: 1.0
Message-Id: <200705020956.59804.gene.heskett@gmail.com>
Content-Type: text/plain; charset="iso-8859-1"
Content-Transfer-Encoding: quoted-printable
Content-Disposition: inline
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Stefan Richter <stefanr@s5r6.in-berlin.de>
Cc: Kristian =?iso-8859-1?q?H=F8gsberg?= <krh@redhat.com>, LKML <linux-kernel@vger.kernel.org>, Olaf Hering <olh@suse.de>, Andrew Morton <akpm@linux-foundation.org>, linux1394-devel <linux1394-devel@lists.sourceforge.net>, Linus Torvalds <torvalds@linux-foundation.org>

On Wednesday 02 May 2007, Stefan Richter wrote:
>Olaf Hering wrote:
>> On Tue, May 01, Kristian H=F8gsberg wrote:
>>>   drivers/firewire/Kconfig          |   60 ++
>>
>> NACK.
>> Upgrade the current drivers/ieee1394/ with the new code,
>
>Last time I believe I was the only one who asked whether to put it into
>drivers/ieee1394 instead of another directory.  Of course I acknowledge
>that everytime a new review round is started, people do reconsider.
>Especially since we had a gap of a few months since the last LKML review.
>
>> and keep all existing module names.
>
>I'm impartial to that.  Using same names might ease the transition from
>the userspace side, as far as there is userland which relies on module
>names.
>
>A certain drawback of same names would be that geeks cannot install both
>stacks at once during the transition period.  Therefore, checking
>whether eventual problems are in fact regressions involves a module
>unload/ configure/ build/ install/ reload cycle, instead of just module
>unload/ reload.  This especially means we can only get help from testers
>who are able to build kernels.
>
>Other opinions?

I can and do build my own kernels so that's not a problem for me.  I also h=
ave=20
a firewire movie camera that went through absolute hell the last time a=20
firewire upgrade came by, and it was over 5 months before I had a working=20
kino install again.  So I'd vote unconditionally to have 2 trees to select=
=20
from at module load time until the shakeout has produced usable code in the=
=20
2nd tree.

>From me, its a definite ACK.

--=20
Cheers, Gene
"There are four boxes to be used in defense of liberty:
 soap, ballot, jury, and ammo. Please use in that order."
-Ed Howdershelt (Author)
I owe, I owe,
It's off to work I go...



