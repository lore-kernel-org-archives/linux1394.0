Message-ID: <4465DC1B.2080809@joow.be>
From: Pieter Palmers <pieterp@joow.be>
MIME-Version: 1.0
Subject: Re: [patch] some performance optimisations for review
References: <445FAA60.1070107@joow.be> <44611189.6060709@s5r6.in-berlin.de> <4461B23E.90208@joow.be> <4461D122.3070001@s5r6.in-berlin.de> <44621282.3020202@joow.be> <44622C2F.8010908@s5r6.in-berlin.de> <44630983.1070906@joow.be> <4464EB62.7000600@s5r6.in-berlin.de>
In-Reply-To: <4464EB62.7000600@s5r6.in-berlin.de>
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Sat May 13 06:26:58 2006
Content-Type: text/plain; charset=ISO-8859-1; format=flowed
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Stefan Richter <stefanr@s5r6.in-berlin.de>
Cc: Linux1394-Devel <linux1394-devel@lists.sourceforge.net>

Stefan Richter wrote:
> Pieter Palmers wrote:
> 
>> And another one to think about:
>> what about reordering the struct members according to use frequency? 
>> Apparently this is good wrt cache performance (wasn't Andrew Morton 
>> working on something like this).
> 
> 
> Is there anywhere information available about the size of a struct at 
> which reordering would begin to show effects?

I have been googling around for this, but I can't seem to find anything 
conclusive. I also forgot to bookmark the page that described this, and 
I can't find it anymore.

It's probably a side effect anyway.

Pieter



