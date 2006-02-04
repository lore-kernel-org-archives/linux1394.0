Message-ID: <43E47ABD.1040101@s5r6.in-berlin.de>
From: Stefan Richter <stefanr@s5r6.in-berlin.de>
MIME-Version: 1.0
Subject: Re: 2.6.16-rc1-mm5: drivers/ieee1394/oui O=... builds broken
References: <20060203000704.3964a39f.akpm@osdl.org>	 <20060203212507.GR4408@stusta.de>  <43E46F1F.9070503@s5r6.in-berlin.de> <1139045463.3602.1.camel@localhost>
In-Reply-To: <1139045463.3602.1.camel@localhost>
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Sat Feb  4 02:02:07 2006
Content-Type: text/plain; charset=us-ascii; format=flowed
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Johannes Berg <johannes@sipsolutions.net>
Cc: Adrian Bunk <bunk@stusta.de>, Andrew Morton <akpm@osdl.org>, bcollins@debian.org, scjody@modernduck.com, linux-kernel@vger.kernel.org, linux1394-devel@lists.sourceforge.net, sam@ravnborg.org

Johannes Berg wrote:
> On Sat, 2006-02-04 at 10:08 +0100, Stefan Richter wrote:
>>Adrian Bunk wrote:
>>>...
>>>  OUI2C   drivers/ieee1394/oui.c
>>>/bin/sh: drivers/ieee1394/oui2c.sh: No such file or directory
>>>make[3]: *** [drivers/ieee1394/oui.c] Error 127
...
>>How can this be reproduced? IOW which way of building the kernel is broken?
...
> I was pretty sure I tested the normal in-kernel build way,

When I confirmed your patch, I had successfully tested it on pristine 
and on pre-built 2.6.15.1 and 2.6.16-rc1 trees when running make from 
the trees' root directory, using the default shell of MDK 10.1.

But Adrian is right, "make O=/some/place/else" is broken. Which answers 
my question above.
-- 
Stefan Richter
-=====-=-==- --=- --=--
http://arcgraph.de/sr/



