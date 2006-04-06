From: Gene Heskett <gene.heskett@verizon.net>
Subject: Re: [patch] libavc1394 fix for improper handling of INTERIM responses
In-reply-to: <4433EC88.6030605@joow.be>
Reply-to: gene.heskett@verizononline.net
Message-id: <200604061001.47606.gene.heskett@verizon.net>
MIME-version: 1.0
References: <4433EC88.6030605@joow.be>
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Thu Apr  6 07:03:04 2006
Content-type: text/plain; charset=us-ascii
Content-transfer-encoding: 7bit
Content-disposition: inline
List-Id: <linux1394-devel.lists.sourceforge.net>
To: linux1394-devel@lists.sourceforge.net

On Wednesday 05 April 2006 12:12, Pieter Palmers wrote:
>The response data of a response after an INTERIM response is discarded
>in the receive handler. this patch fixes this.
>
>Pieter

But will it make my Sony DCR-TVR460 camera work again?  It been busted 
since 2.6.13-rc1.

-- 
Cheers, Gene
People having trouble with vz bouncing email to me should add the word
'online' between the 'verizon', and the dot which bypasses vz's
stupid bounce rules.  I do use spamassassin too. :-)
Yahoo.com and AOL/TW attorneys please note, additions to the above
message by Gene Heskett are:
Copyright 2006 by Maurice Eugene Heskett, all rights reserved.



