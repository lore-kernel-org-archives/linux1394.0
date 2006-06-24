Message-ID: <449D271D.9090704@joow.be>
Date: Sat, 24 Jun 2006 13:50:53 +0200
From: Pieter Palmers <pieterp@joow.be>
MIME-Version: 1.0
Subject: Re: [linux-audio-dev] Re: [Freebob-devel] [REQUEST] test	the	influence
	of linux1394 kernel drivers on scheduling latency
References: <200606230014.k5N0EFJ8005690@auster.physics.adelaide.edu.au>	<1151021526.17952.19.camel@mindpipe>
	<449BBE80.1020004@joow.be> <1151095180.2931.25.camel@mindpipe>
In-Reply-To: <1151095180.2931.25.camel@mindpipe>
Content-Type: text/plain; charset=ISO-8859-1; format=flowed
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Lee Revell <rlrevell@joe-job.com>
Cc: Jonathan Woithe <jwoithe@localhost>, Linux1394-Devel <linux1394-devel@lists.sourceforge.net>, The Linux Audio Developers' Mailing List <linux-audio-dev@music.columbia.edu>, freebob-devel@lists.sourceforge.net

Lee Revell wrote:
> On Fri, 2006-06-23 at 12:12 +0200, Pieter Palmers wrote:
> 
>>> If anything else is running at 99, what happens if you lower those other
>>> processes to 98?
>>>  
>>>
>> I'll have to recheck, but if I remember correcly I have done this 
>> experiment. The only thing at 99 is the system timer. I tried giving it 
>> a lower priority than the latency test thread, which didn't change anything.
>>
> 
> OK thanks, that answers my question.
> 
I found one problem at this point, which is in the latency test 
application itself. Apparently it doesn't acquire the RT priority 
correctly. My mistake.

When trying with rtc_wakeup I get about 40us max. Which is more what I'd 
expect.

I'm going to investigate this further anyway, because I'm not really 
convinced yet. In one of my previous sessions, rtc_wakeup also showed 
large latency values.

TBC

Greets,

Pieter



