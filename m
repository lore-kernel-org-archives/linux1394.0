From: =?ISO-8859-1?B?TWF0dGhpYXMgSORuZWw=?= <matthias@php-site.de>
Reply-To: =?ISO-8859-1?B?TWF0dGhpYXMgSORuZWw=?= <matthias@php-site.de>
Message-ID: <522202677.20040505220113@php-site.de>
Subject: Re: Newbie question
In-Reply-To: <1083782928.4147.3.camel@localhost>
References: <E1BLGAz-0005M4-D2@sc8-sf-mx2.sourceforge.net>
 <26885.1083744653@www16.gmx.net> <1083782928.4147.3.camel@localhost>
MIME-Version: 1.0
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Wed May  5 13:00:13 2004
Content-Type: text/plain; charset=ISO-8859-1
Content-Transfer-Encoding: 8bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Bernard Leach <leachbj@bouncycastle.org>
Cc: linux1394-devel@lists.sourceforge.net

Hi Bernard,

> Yes its the TSB43AA82A, this chipset doesnt support isochronous and
> unfortunately the firewire support in the PP5020 (this is the chip in
> the iPod mini) doen't either.
That's bad :( Actually, I don't need iso for my application :)

> I haven't tried the raw1394 driver... The problem you will likely have
> on the iPod is that all transfers to/from the TSB are done with PIO so
> its not really fast.
Hopefully fast enough for my data.

I compiled the arm-kernel with raw1394 today and there wasn't a
problem. I haven't tried it actually. I will do some test in the next
days. Oops, I forgot to mention I had problems with libraw but I
hadn't enough time to analyse the errors.

cheers
Matthias




