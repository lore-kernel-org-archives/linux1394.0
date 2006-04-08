From: Gene Heskett <gene.heskett@verizon.net>
Subject: Re: [patch] libavc1394 fix for improper handling of INTERIM responses
In-reply-to: <200604081200.21457.dan@dennedy.org>
Reply-to: gene.heskett@verizononline.net
Message-id: <200604081942.14152.gene.heskett@verizon.net>
MIME-version: 1.0
References: <4433EC88.6030605@joow.be>
 <200604061001.47606.gene.heskett@verizon.net>
 <200604081200.21457.dan@dennedy.org>
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Sat Apr  8 16:43:10 2006
Content-type: text/plain; charset=us-ascii
Content-transfer-encoding: 7bit
Content-disposition: inline
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Dan Dennedy <dan@dennedy.org>
Cc: linux1394-devel@lists.sourceforge.net

On Saturday 08 April 2006 15:00, Dan Dennedy wrote:
>On Thursday 06 April 2006 07:01, Gene Heskett wrote:
>> On Wednesday 05 April 2006 12:12, Pieter Palmers wrote:
>> >The response data of a response after an INTERIM response is
>> > discarded in the receive handler. this patch fixes this.
>> >
>> >Pieter
>>
>> But will it make my Sony DCR-TVR460 camera work again?  It been
>> busted since 2.6.13-rc1.
>
>Hi Gene, I have been seeing your warning flags. I am using Kino and
> dvgrab on 2.6.15 just fine.

Humm, if you have the time, can you supply a complete dependency list 
please?  Here, I've updated some stuff, then ran into dependency hell 
just trying to update kino from 7.5 to 7.6.  8.0 flat refused 
to ./configure.  I realise I may have to rip some stuff out by the 
roots and start over now, so I need to know exactly what versions of 
what I go searching for.  It gets doubly confusing when libraw1394.so.8 
is actually in a file thats older according to that rpms version 
number, and the latest one contains libraw1394.so.5.

Thanks.
-- 
Cheers, Gene
People having trouble with vz bouncing email to me should add the word
'online' between the 'verizon', and the dot which bypasses vz's
stupid bounce rules.  I do use spamassassin too. :-)
Yahoo.com and AOL/TW attorneys please note, additions to the above
message by Gene Heskett are:
Copyright 2006 by Maurice Eugene Heskett, all rights reserved.



