Date: Sun, 29 Apr 2007 15:01:54 +0200 (MEST)
From: Jan Engelhardt <jengelh@localhost>
Subject: Re: [PATCH 13/30] Use menuconfig objects - IEEE1394
In-Reply-To: <46333211.6030506@s5r6.in-berlin.de>
Message-ID: <Pine.LNX.4.61.0704291454050.506@yvahk01.tjqt.qr>
References: <46333211.6030506@s5r6.in-berlin.de>
MIME-Version: 1.0
Content-Type: TEXT/PLAIN; charset=US-ASCII
Content-Transfer-Encoding: 8bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Stefan Richter <stefanr@s5r6.in-berlin.de>
Cc: linux1394-devel@lists.sourceforge.net, Linux Kernel Mailing List <linux-kernel@vger.kernel.org>

Hi,

>Jan Engelhardt wrote:
>>On Apr 28 2007 12:41, Stefan Richter wrote:
>>
>>> So, shall I put Jan's patch aside until there is only one stack left?
>>
>> Sort of. [...] when a menu has two or three choices (in this case:
>> larger subsystems), it's rand() for me whether or not to convert
>> to menuconfig. Feel free.
>
> I'll see if anybody out there will voice an opinion, to tip the
> balance one way or another.

Seems like silence. Anyway, your suggestion in 
http://lkml.org/lkml/2007/4/28/108 sounds not bad, and since it's cheap, 
I have the patch for it. (To be posted when I am through with more 
menus.)


Regards,
Jan
-- 



