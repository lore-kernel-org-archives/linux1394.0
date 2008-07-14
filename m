Message-ID: <487B20A4.10509@joow.be>
Date: Mon, 14 Jul 2008 11:47:16 +0200
From: Pieter Palmers <pieterp@joow.be>
MIME-Version: 1.0
Subject: Re: Iso header timestamp
References: <1215920480.17963.35.camel@pisces.mit.edu>	<4879E537.5070807@s5r6.in-berlin.de>	<1215966984.17963.55.camel@pisces.mit.edu>	<487A50C9.8060907@s5r6.in-berlin.de>
	<1215984773.7646.3.camel@pisces.mit.edu>
In-Reply-To: <1215984773.7646.3.camel@pisces.mit.edu>
Content-Type: text/plain; charset=ISO-8859-1; format=flowed
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: David Moore <dcm@MIT.EDU>
Cc: Stefan Richter <stefanr@s5r6.in-berlin.de>, linux1394-devel@lists.sourceforge.net

David Moore wrote:
> On Sun, 2008-07-13 at 21:00 +0200, Stefan Richter wrote:
> 
>> The benefit of doing "rrrr tttt , hhhh hhhh (, cccc cccc)*" in case of 
>> header_size = 8 or more would be that this is the format as per OHCI 1.1 
>> section 10.6.2.1.  If you do it the other way around, the kernel would 
>> have to swap the first two quadlets for each header.
>>
> 
> The kernel already has to do a manual fixup of endianness for these
> quadlets, so there is no extra work to do the ordering this way.
> 

On a slightly different topic:

Is the OHCI hardware byte-swap feature used in the new modules?
If not: why not?

Is there a clean way in the API to add this functionality later on 
(should it not already be there)? Given the fact that most machines are 
little endian, I think it might be an interesting option to have.

Greets,

Pieter




