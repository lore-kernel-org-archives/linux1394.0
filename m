Message-ID: <4FDA000F.3090806@web.de>
Date: Thu, 14 Jun 2012 17:15:27 +0200
From: Christoph Kuhr <christoph.kuhr@web.de>
MIME-Version: 1.0
Subject: Re: help with IEC61883 and IEEE1394 / IEEE1722
References: <4FCE4EE0.9030804@web.de> <4FCF070E.50700@ladisch.de>
	<20120606144803.1481c537@stein> <20120606145356.25c931c2@stein>
	<4FD5DCB5.70500@web.de> <4FD642A2.3080200@ladisch.de>
	<4FD9A33D.7020901@web.de> <4FD9A930.1020107@ladisch.de>
	<20120614151132.4111cdd8@stein>
In-Reply-To: <20120614151132.4111cdd8@stein>
Content-Type: text/plain; charset=ISO-8859-1
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Stefan Richter <stefanr@s5r6.in-berlin.de>
Cc: linux1394-devel@lists.sourceforge.net

Hi Stefan,
> Added linux1394-devel back in, although it is only marginally on topic.
i just removed it because of my "whitepaper" question...

> Christoph could certainly write a Jack backend client similar to NetJack.
> But if he ends up needing a kernel part and a userspace part for that,
> i.e. a new kernel-to-usermode ABI would be involved, then the difficulty
> of the project would be increased and the acceptance both upstream and
> downstream dramatically decreased.
at least the MSRP module, already done and running by philip foulkes,
has to be in the kernel.
as well as the kernel has to be configured to use the PHC (PTP Hardware
clock) API which already works with the ptpd2 daemon.
i wanted to keep as much in userspace as possible.

> Third, an implementation as Jack client would restrict the userbase
> of this project to those who don't mind having to run Jack and having to
> make their audio applications work with Jack.  E.g., somehow I have
> difficulties imagining an automotive embedded computer running Jack as
> part of its core infrastructure.
right! it shall also run on embedded system, that is the reason, why i
want to keep it independent from alsa.
the library shall provide a "translation" from 1722 to PCM, just
depending on MSRP and PHC.

> However there are some more points to consider, like
>   - does Christoph perhaps feel more at home with writing 10000 LOC
>     usermode code compared to 2000 LOC kernelmode code?
what would work better? regarding not only kernel issues, but the whole
usage?

>   - Does he care about audio only or would he like his code to be
>     partially reusable for video bridging as well?
since i love VLC, i wanted the library to fit its needs too.

>   - Is this about streaming only, or is IEEE 1722.1-draft discovery and
>     connection management in scope as well?
yes, its in scope as well, and there already is a C++ library by jeff
koftinoff

>   - What about the clock synchronization aspect of AVB networks, is it
>     posing any requirements on the to be used programming interfaces and
>     on the to be targeted client software?
an interface for this is partly met by 1722.1... set_clock_source,
presentation_timestamps... and some other things.


Regards
Ck



