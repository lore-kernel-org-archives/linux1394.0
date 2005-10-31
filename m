Message-ID: <4366940B.4030902@s5r6.in-berlin.de>
From: Stefan Richter <stefanr@s5r6.in-berlin.de>
MIME-Version: 1.0
Subject: Re: [PATCH 4/7] ieee1394: partial whitespace cleanup
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Mon Oct 31 14:02:22 2005
Content-Type: text/plain; charset=us-ascii; format=flowed
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: linux1394-devel@lists.sourceforge.net

I wrote:
> sbp2: various code formatting cleanups
> ohci1394: remove form feed characters

BTW, I first attempted a complete whitespace patch for the whole 1394 
subsystem. Lindent created a diff of about 800kB size. However it had 
too many bad choices where to split long lines, and many erroneous 
formattings too, so I gave quickly up to beautify Lindent's output and 
submitted only the sbp2 part.
-- 
Stefan Richter
-=====-=-=-= =-=- =====
http://arcgraph.de/sr/



