Message-ID: <444D3A47.4050806@joow.be>
From: Pieter Palmers <pieterp@joow.be>
MIME-Version: 1.0
Subject: Re: [patch] replace modulo operation by branch in libraw1394
References: <4447D45A.90808@joow.be> <1145636040.21176.4.camel@grayson>
In-Reply-To: <1145636040.21176.4.camel@grayson>
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Mon Apr 24 13:52:01 2006
Content-Type: text/plain; charset=ISO-8859-1; format=flowed
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Ben Collins <bcollins@ubuntu.com>, linux1394-devel@lists.sourceforge.net

Ben Collins wrote:
> On Thu, 2006-04-20 at 20:35 +0200, Pieter Palmers wrote:
> 
>>The title says it all I guess.
>>
>>replaces anu modulo operator that is called after an increment-by-one by 
>>a branch based equivalent. This compiles into more efficient code on x86.
> 
> 
> How much more efficient? Do you have some assembly or numbers to prove
> that this is the case? I really like the readability of the code that is
> already there, so unless it's a measurable improvement, I'd have to say
> -1 to the patch (note, it's not my decision, just putting in my two
> cents).
> 

The key performance gain here is the elimination of the division and/or 
multiplication operations. These are known to be problematic 
instructions (e.g. http://www.agner.org/assem/ p114-115). Way more 
problematic than a simple increments and tests. And as Jens pointed out, 
there doesn't even have to be a branch involved on modern processors.

The main issue is that these operations are in a highly active part of 
the code, as they are executed for every packet sent or received.

As a second note, I don't think readability has to be sacrificed for 
efficiency. Which one is more readable:

   handle->next_packet=(handle->next_packet++) % stat->config.buf_packets;

or:

   handle->next_packet++;
   if(handle->next_packet >= stat->config.buf_packets)
      handle->next_packet=0;

My opinion is that the second piece of code is actually a better 
reflection of what is happening. I find it more difficult to interpret 
the modulo operator as a wrap around operation than the 
if-too-big-then-zero notation.

And as a third note: I think that every bit of extra performance that 
can be obtained in a cross-platform way is worth the effort. If that 
makes the code less readable, add some comment lines to explain the code.

Together we now have 4 cents ;)

Greetes,

Pieter




