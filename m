Message-ID: <420C93B5.3060207@informatik.uni-bremen.de>
From: Arne Caspari <arnem@informatik.uni-bremen.de>
MIME-Version: 1.0
Subject: Re: Camera sync
References: <Pine.LNX.4.58.0502101304480.26004@indigo.cs.yorku.ca> <1108100498.1825.4.camel@spiff>
In-Reply-To: <1108100498.1825.4.camel@spiff>
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Fri Feb 11 03:19:22 2005
Content-Type: text/plain; charset=ISO-8859-1; format=flowed
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Damien Douxchamps <damien@douxchamps.net>
Cc: linux 1394 development list <linux1394-devel@lists.sourceforge.net>

Damien Douxchamps wrote:
> Hi Andrew,
> 
> On Thu, 2005-02-10 at 13:07 -0500, Andrew Hogue wrote:
> 
>>Hi all,
>>
>>I was just wondering if you could give me more insight as to how firewire
>>cameras are synchronized on the bus?
>>
>>Lets say 3 cameras are on the bus, does the hardware ensure that the
>>current captured frames from all cameras are the same instant in time?
>>
>>How accurate is the synchronization and what is the easiest way to test
>>the sync?
> 
> 
> The cameras are in general _not_ synchronised. To sync cameras you can:
> 
> - get cameras that do auto-sync, like some Point Grey cameras.
> - use external triggering
> - use the "broadcast" address when starting ISO.

I can't speak for others but the way I will try on our cameras is to use 
the cycle counter as a timing base for synchronization. This means I 
will resync the AFEs of the cameras on a regular basis on every camera 
when they see a certain cycle counter value. I guess what point grey 
does would be more or less the same.

External triggering usually does not reach the frame rate you can 
achieve in streaming mode. With external triggering, the frame rate is 
usually ( camera FPS - integration time ) so you mostly only reach 15 
FPS with standard cameras instead of 30 FPS.

I would not recommend the broadcast method since I would expect the 
camera timings differ slightly over time due to component tolerances.

  /Arne



