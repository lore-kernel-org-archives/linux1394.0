Message-ID: <44508B2A.2020508@joow.be>
From: Pieter Palmers <pieterp@joow.be>
MIME-Version: 1.0
Subject: Re: [patch] replace modulo operation by branch in libraw1394
References: <4447D45A.90808@joow.be> <1145636040.21176.4.camel@grayson> <444D3A47.4050806@joow.be> <444FEA4D.202@gmx.net>
In-Reply-To: <444FEA4D.202@gmx.net>
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Thu Apr 27 02:14:26 2006
Content-Type: text/plain; charset=ISO-8859-1; format=flowed
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Jens Maurer <Jens.Maurer@gmx.net>
Cc: linux1394-devel@lists.sourceforge.net

Jens Maurer wrote:

>
> Pieter Palmers wrote:
>
>> The main issue is that these operations are in a highly active part 
>> of the code, as they are executed for every packet sent or received.
>
>
>> And as a third note: I think that every bit of extra performance that 
>> can be obtained in a cross-platform way is worth the effort. If that 
>> makes the code less readable, add some comment lines to explain the 
>> code.
>
>
> Usually, a profiler-driven approach to performance optimization is
> much more efficient in terms of developer time than just randomly
> replacing expensive-looking instructions by cheaper ones.
>
> "oprofile" is a very nice tool to provide system-level profiles that
> tell you where the real CPU usage happens.  It is useful to focus
> on these areas first.  I haven't seen a multiplication or division
> executed 8000 times per second (max) to show up significantly on these
> profiles, but general interrupt and memcpy overhead definitely is.

oprofile is exactly what led me to the modulo operator in the first 
place. I ran an ISO send/receive program for a while (several hours) and 
then annotated the source. It was clearly visible that there was a 
problem with the modulo operator. I don't have the results anymore, so 
you'll have to take my word on it (I did post some on the list a while 
ago). Anyway you can always repeat the experiment.

If I rember correctly, replacing the modulo operation had about a 0.5% 
gain on CPU usage on my cpu. The question of course is if that is 
significant.

Pieter



