Message-ID: <410664BC.2070006@controlnet.com>
From: Mark Knecht <mknecht@controlnet.com>
MIME-Version: 1.0
Subject: Re: Any commitment to support for high-end audio over 1394b?
References: <41053910.1070502@controlnet.com> <1090887647.1988.203.camel@localhost.localdomain>
In-Reply-To: <1090887647.1988.203.camel@localhost.localdomain>
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Tue Jul 27 07:21:37 2004
Content-Type: text/plain; charset=us-ascii; format=flowed
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Dan Dennedy <dan@dennedy.org>
Cc: Linux1394-Devel <linux1394-devel@lists.sourceforge.net>

Dan Dennedy wrote:
> On Mon, 2004-07-26 at 13:02, Mark Knecht wrote:
> 
>>Hi,
>>    I'm moderately interested in purchasing a new unit from RME that 
>>does higher end recording studio audio over 1394b.
>>
>>http://www.rme-audio.com/english/firewire/ff800.htm
>>
>>However it would seem a waste to spend $1800 and then not be able to use 
>>it under Linux. (I am mostly a Windows user for this sort of stuff.)
>>
>>    Are there any serious plans to support equipment like this? Is there 
>>any developer with a serious interest in this sort of stuff? I'm 
>>thinking that traditionally RME has been a fairly Linux friendly 
>>company, releasing specs for their audio cards and such, so I'd be 
>>hopeful that there could be some level of support there.
> 
> 
> A few of us have been working heavily on libiec61883, which includes the
> amdtp protocol and functions for working with plug control registers and
> connection management procedures. This replaces the amdtp and cmd kernel
> modules. Hugo Villeneuve and Kristian Hogsberg have done all the work on
> amdtp as I do not have any audio equipment. I hope the RME does not
> require much more than IEC 61883 support. The next thing, then, is to
> integrate it with audio applications. Some have wondered about ALSA
> support somehow, and I have no idea how that will work. However, it
> seems a jack provider or backend implementation could be created fairly
> easily. However, you really need to hookup with someone who wants to
> code and has a unit. Whatever happened to Bob Ham as I thought he was
> interested?
> 
> 
> 
Dan,
    Thanks for the updates. That's about the picture I had on my own, 
without being able to fill in all the names. I dont know yet what 
protocols RME is using, but I assume this time around they are standard. 
Their earlier line used a 1394 cable, but they clearly told you that 
they were using their own protocol and you couldn't put any 1394 devices 
on the cable. This time around I think they want the laptop recording 
market without requiring a special Cardbus adapter card. (And so do we, 
the laptop recording community!)

    I don't know where Bob Ham disappeared to. I actually shipped him 2 
1394 adapter cards to allow him to do the 1394 JAck work. Nothing much 
ever came of it and he sort of disappeared after his first release. I 
suppose I should write him and make sure he's OK, but there's no way 
he's going to have the money to buy one of these boxes and do the work.

    Actually, this is always the hard/slow part of the develop process - 
getting hardware into the hands of a developer. I wish there was someone 
who could work remotely with my hardware so that they didn't have to 
spend the bucks, or talk the company into providing freebies.

    Anyway, thanks for the updates. Maybe one of these days we'll see 
some support for stuff like this. Good to know 1394 is gettign ready.

Cheers,
Mark



