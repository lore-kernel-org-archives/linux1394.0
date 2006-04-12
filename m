Message-ID: <443DF3A9.7080805@monom.org>
From: Daniel Wagner <wagi@monom.org>
MIME-Version: 1.0
Subject: Re: [patch] libavc1394 fix for improper handling of INTERIM responses
References: <4433EC88.6030605@joow.be> <443CC4BE.1060600@joow.be> <443D2B0E.8090600@joow.be> <200604121150.15347.dan@dennedy.org>
In-Reply-To: <200604121150.15347.dan@dennedy.org>
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Wed Apr 12 23:46:11 2006
Content-Type: text/plain; charset=ISO-8859-1; format=flowed
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Dan Dennedy <dan@dennedy.org>
Cc: Pieter Palmers <pieterp@joow.be>, Linux1394-Devel <linux1394-devel@lists.sourceforge.net>

>>> Try if this helps:
>>>        if (raw1394_poll.revents & POLLIN) {
>>> +        fr->length=0;
>>>          raw1394_loop_iterate(handle);
>>>          response = fr->data;
>>>          ntohl_block(response, fr->length);
>>>        }
>>>

With this patch the message after the interim is correctly received.

> 
> No, you had sent the patch and I have already committed everything in it 
> including what I see in the latest resent patch, but anonymous CVS at SF is 
> horribly out-of-date. Is that the confusion? 

I have your changes in my sandbox. avc1394_simple has version 1.19

> I want to kick out a new libavc1394 release ASAP to help out FreeBoB users 
> because of this problem. Am I being overly optimistic that they will not need 
> a CVS HEAD version for a while? 

Yes, that would be great.

> I will wait for Daniel to confirm the patch Pieter just resent resolves the 
> problem before the release....

Pieter's explanation why the above patch is needed makes perfectly 
sense. Indeed, the avc_fcp_handler has a dependency on fr->length.

cheers,
daniel




