Message-ID: <4638EEA6.9020609@redhat.com>
Date: Wed, 02 May 2007 16:03:50 -0400
From: =?UTF-8?B?S3Jpc3RpYW4gSMO4Z3NiZXJn?= <krh@redhat.com>
MIME-Version: 1.0
Subject: Re: [git pull] New firewire stack
References: <4637A29F.6070302@redhat.com> <20070502122147.GA31215@suse.de>
	<4638888B.4080908@s5r6.in-berlin.de>
	<20070502152732.GG3531@stusta.de>
In-Reply-To: <20070502152732.GG3531@stusta.de>
Content-Type: text/plain; charset="utf-8"; format=flowed
Content-Transfer-Encoding: quoted-printable
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Adrian Bunk <bunk@stusta.de>
Cc: LKML <linux-kernel@vger.kernel.org>, Stefan Richter <stefanr@s5r6.in-berlin.de>, Olaf Hering <olh@suse.de>, Andrew Morton <akpm@linux-foundation.org>, linux1394-devel <linux1394-devel@lists.sourceforge.net>, Linus Torvalds <torvalds@linux-foundation.org>

Adrian Bunk wrote:
> On Wed, May 02, 2007 at 02:48:11PM +0200, Stefan Richter wrote:
>> Olaf Hering wrote:
>>> On Tue, May 01, Kristian H=C3=B8gsberg wrote:
>>>
>>>>   drivers/firewire/Kconfig          |   60 ++
>>> NACK.
>>> Upgrade the current drivers/ieee1394/ with the new code,
>> Last time I believe I was the only one who asked whether to put it into
>> drivers/ieee1394 instead of another directory.  Of course I acknowledge
>> that everytime a new review round is started, people do reconsider.
>> Especially since we had a gap of a few months since the last LKML review.
>>
>>> and keep all existing module names.
>> I'm impartial to that.  Using same names might ease the transition from
>> the userspace side, as far as there is userland which relies on module
>> names.
>>
>> A certain drawback of same names would be that geeks cannot install both
>> stacks at once during the transition period.  Therefore, checking
>> whether eventual problems are in fact regressions involves a module
>> unload/ configure/ build/ install/ reload cycle, instead of just module
>> unload/ reload.  This especially means we can only get help from testers
>> who are able to build kernels.
>>
>> Other opinions?
>=20
> An advantage of changing the names is that they are now prefixed.
> But looking at them, there will again be the point whether everyone will=
=20
> think that "fw" is firmware, and perhaps switching to the (although=20
> longer) prefix "firewire" might make sense?

I like "firewire" better, I'm already using that for the userspace header=20
file.  Renaming the modules to firewire-core, firewire-ohci and firewire-sb=
p2=20
sounds good to me.

Kristian




