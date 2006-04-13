Message-ID: <443E5A3F.6020308@monom.org>
From: Daniel Wagner <wagi@monom.org>
MIME-Version: 1.0
Subject: Re: [patch] libavc1394 fix for improper handling of INTERIM responses
References: <4433EC88.6030605@joow.be> <200604121150.15347.dan@dennedy.org> <443DF3A9.7080805@monom.org> <200604130003.21795.dan@dennedy.org>
In-Reply-To: <200604130003.21795.dan@dennedy.org>
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Thu Apr 13 07:04:07 2006
Content-Type: text/plain; charset=ISO-8859-1; format=flowed
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Dan Dennedy <dan@dennedy.org>
Cc: Pieter Palmers <pieterp@joow.be>, Linux1394-Devel <linux1394-devel@lists.sourceforge.net>

[The public libavc1394 version is still not updated]

> I am sorry, but you were supposed to have tested the other patch recently sent 
> by Pieter. The above was a miscommunication on the part of Pieter because he 
> had temporarily forgotten about the other patch. IOW, you need to back out 
> the above change, locate the patch that places "fr->length=0; fr->date=0;" 
> *before* the if statement, apply it and test it. I hope that is clear!

Yes. Sorry, I didn't completely understand want the meant previously.

>>> No, you had sent the patch and I have already committed everything in it
>>> including what I see in the latest resent patch, but anonymous CVS at SF
>>> is horribly out-of-date. Is that the confusion?
>> I have your changes in my sandbox. avc1394_simple has version 1.19
> 
> 1.20 already contains the "fr->length=0; fr->date=0;" patch,

I have applied the interim_part2.patch to version 1.19 and everything 
works fine.

> 1.21 contains the new avc1394_transaction_block2() function.

Still waiting :)

daniel

ps: I'll be offline this weekend. So don't expect any answer before 
Tuesday.



