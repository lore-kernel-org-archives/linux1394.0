Message-ID: <410906DB.7030908@controlnet.com>
From: Mark Knecht <mknecht@controlnet.com>
MIME-Version: 1.0
Subject: Re: Any commitment to support for high-end audio over 1394b?
References: <41053910.1070502@controlnet.com>	<1090887647.1988.203.camel@localhost.localdomain>	<410664BC.2070006@controlnet.com>	<1091067496.1988.227.camel@localhost.localdomain> <20040728225128.6937f182.hugo@hugovil.com>
In-Reply-To: <20040728225128.6937f182.hugo@hugovil.com>
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Thu Jul 29 07:18:01 2004
Content-Type: text/plain; charset=us-ascii; format=flowed
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: linux1394-devel@lists.sourceforge.net

Hugo Villeneuve wrote:
>>>    Actually, this is always the hard/slow part of the develop process - 
>>>getting hardware into the hands of a developer. I wish there was someone 
>>>who could work remotely with my hardware so that they didn't have to 
>>>spend the bucks, or talk the company into providing freebies.
>>
>>Yeah, I can not make a committment to this. It seems like an expensive
>>proprosition with high risk that I would not do it. The only thing I can
>>think of is that Hugo will take an interest. He is on a little break at
>>the moment. So, you can check his interest and capability when he
>>resurfaces.
> 
> 
> Hi,
> 
> 	I checked the website for the device you mention, but I couldn't find anything about what protocols or standards it uses. If it uses the IEC61883 protocol, then supporting this device should be relatively easy, the only problem being the lack of ALSA or JACK support. Just to give you an idea, I'm currently working on a high-end, multi-channel playback/recording Firewire unit I developped, and I'm able to stream and record 8 channels simultaneously, using libiec61883. But I'm doing so using custom made playback and recording applications, not through ALSA or JACK. I don't think I will be able to work on a ALSA or JACK support right now, but I will be more than happy to help you or anyone who would like to do so.
> 
> 	Hugo.
> 
> 

Hugo,
    Thanks for the offer to lend a hand. I think this is probably too 
risky to undertake at this point, at least on my limited budget. If I 
was going to spend $1500 (street price through a dealer friend) then I'd 
want to be very sure that the money was going to produce results in the 
near future. I think there's just too much risk here and probably not 
enough interest.

    If I might ask, why are you limiting yourself to 8 channels over 
1394? Is that a limitation of the device you designed? I hope it's not a 
real or perceived limitation of the Linux 1394 stack. I'm doing 18 
channels of audio (actually 18 in and 18 out) plus all of my 1394 disk 
access recording and playback, under Windows. Even that doesn't add up 
to that much bandwidth, although I think the number of packets/sec gets 
up there a bit sometimes.

Thanks,
Mark



