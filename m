Message-ID: <444FE78B.7060306@gmx.net>
From: Jens Maurer <Jens.Maurer@gmx.net>
MIME-Version: 1.0
Subject: Re: [patch] replace modulo operation by branch in libraw1394
References: <4447D45A.90808@joow.be> <4447EC8F.1010003@s5r6.in-berlin.de> <4447FDD2.70806@gmx.net> <444D3353.8080701@joow.be>
In-Reply-To: <444D3353.8080701@joow.be>
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Wed Apr 26 14:35:03 2006
Content-Type: text/plain; charset=us-ascii; format=flowed
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Pieter Palmers <pieterp@joow.be>
Cc: Linux1394-Devel <linux1394-devel@lists.sourceforge.net>

Pieter Palmers wrote:
> Jens Maurer wrote:
> 
>> Further, at least my gcc 4.0 sometimes has difficulties finding out
>> that the access to handle->next_packet in the "if" is actually to
>> the same variable than the increment in code like this, thus no
>> further memory access is necessary:
>>
>>         handle->next_packet++;
>>         if(handle->next_packet >= stat->config.buf_packets)
>>             handle->next_packet=0;
> 
> 
> What do you mean with this statement? I read this as that GCC generates 
> assembly that fetches/stores the handle->next_packet from/to memory 
> before/after each operation.

Yes.

I believe while looking through the compiler's assembly output,
I saw code similar to the above where the compiler did not avoid
the branch, for example because it figured that
handle->next_packet and stat->config.buf_packets could actually
be the same location in memory and incrementing the first could
have changed the latter.  At least gcc 4.1 should have sufficiently
advanced alias analysis to determine that "handle" and "stat"
are of different type and thus cannot point to the same memory
location, ever.  (Otherwise, it's undefined behavior.)

> Wouldn't that be solved by introducing a local variable like this:

Yes, but then we've got enough lines of code to warrant a separate
(inline) function to explain what we really want to do.

Jens Maurer




