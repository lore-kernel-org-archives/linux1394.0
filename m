Message-ID: <404F58E9.1030809@controlnet.com>
From: Mark Knecht <mknecht@controlnet.com>
MIME-Version: 1.0
Subject: Re: disable one 1394 adapter?
References: <404DE1D3.9050201@controlnet.com> <1078934564.1767.5.camel@marksmusic.myvnc.com> <20040310171855.GM16853@phunnypharm.org>
In-Reply-To: <20040310171855.GM16853@phunnypharm.org>
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Wed Mar 10 10:24:05 2004
Content-Type: text/plain; charset=us-ascii; format=flowed
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Ben Collins <bcollins@debian.org>
Cc: Mark Knecht <markknecht@comcast.net>, Linux1394-Devel <linux1394-devel@lists.sourceforge.net>

Ben Collins wrote:
> On Wed, Mar 10, 2004 at 08:02:45AM -0800, Mark Knecht wrote:
> 
>>On Tue, 2004-03-09 at 07:25, Mark Knecht wrote:
>>
>>>Hi,
>>>    In a system with two 1394 adapters, how can I tell the driver stack 
>>>to just ignore a specific one of them?
>>>
>>>Thanks,
>>>Mark
>>>
>>
>>Is there no one to respond to this question? 
>>
>>This machine is using 5-7% CPU time dealing with bad interrupts coming
>>from a Sound Blaster 1394 port that is supposedly OHCI but the Linux
>>stack doesn't handle correctly. I'd really like to find a way to tell
>>the 1394 stack jsut to not use the card.
>>
>>I'm on a 2.4.25 kernel.
> 
> 
> The only thing I know of is to hardwire ohci1394.c to ignore this
> device.
> 

Ben,
    Thanks for the response. That's a disappointing answer for a 
non-programmer like me, and frankly I'm a bit surprised. A very useful 
feature in Windows' Hardware Manager is to manage the driver for a given 
card, including the ability to completely disable a card if necessary. I 
guess Linux, at least in the global sense, has no cabilities like this?

    Do you happen to know if any specific distribution might have some 
capabilitiy in this area?

    The Alsa drivers do have some cability to assign certain parameters 
to certain drivers using an index feature, although I'm not sure this 
can be used to shut off one of two identical cards.

    Anyway, thanks for the response. I guess I probably have no 
realistic option other than to remove the card completely and lose sound 
if I want 1394 support, other than working with you or someone else to 
debug what's really wrong with this thing. I apparently am not the only 
person who has reported problems with this card.

Cheers,
Mark



