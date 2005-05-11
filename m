Mime-Version: 1.0 (Apple Message framework v622)
In-Reply-To: <1115645689.23109.7.camel@kino.dennedy.org>
References: <c840e15f86e5ddd6f076fcc9611d7c09@key.net> <427BACAE.8010606@dennedy.org>  <e9cc1bc868ccecb338a5c32aff98e72b@key.net> <1115645689.23109.7.camel@kino.dennedy.org>
Message-Id: <5881a96385e0dc45d758198b023548d8@key.net>
From: Travis Griggs <tgriggs@key.net>
Subject: Re: Cycle seconds
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Wed May 11 23:56:36 2005
Content-Type: text/plain;
	charset="US-ASCII";
	format="flowed"
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Linux1394-Devel <linux1394-devel@lists.sourceforge.net>

On May 9, 2005, at 6:34, Dan Dennedy wrote:

> On Fri, 2005-05-06 at 12:07 -0700, Travis Griggs wrote:
>> I'm fine with 8 seconds of additional information. I'm actually using 
>> a
>> chasing counters, odd or even, to get simply just 2 seconds of delay
>> (rather than the nominal one). I'd just like a cleaner way to do it.
>> Going to 4 might be handy, but that's definitely tops.
>>
>> It sounds Iike this is a change to the userspace library code then?
>> It's not something I can access as is from the current library?
>
> No, this is a change to ohci1394.c in the kernel, and the userspace 
> libs
> will just pass it through. However, you might have to do something in
> your code to separate the bits of the cycle count from the cycle
> seconds.

Bummer. It seemed, that when I asked about this eons ago, someone said 
there was some generic api to read the ohci registers from libraw, and 
you could just get the cycle time that way. But I'm not seeing that API 
or finding those old posts.

--
Travis Griggs
Objologist
My Other Machine runs OSX. But then... so does this one.


-----------------------------------------
DISCLAIMER: This email is bound by the terms and conditions described at
http://www.key.net/disclaimer.htm




