Message-ID: <3E402894.6090108@maasdigital.com>
From: Dan Maas <dmaas@maasdigital.com>
MIME-Version: 1.0
Subject: Re: can't compile newest drivers
References: <NDBBLGIKBJENLAMOLFHGEEAOBFAB.mknecht@controlnet.com>
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Tue Feb  4 12:51:05 2003
Content-Type: text/plain; charset=us-ascii; format=flowed
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Mark Knecht <mknecht@controlnet.com>
Cc: Dan Dennedy <dan@dennedy.org>, Linux1394dev <linux1394-devel@lists.sourceforge.net>

>    This was not clear before, and is likely the cause of the problems I had
> over the weekend. Thanks for pointing that out.

Dan is correct but keep in mind we haven't back-ported rawiso to the 
linux-2.4 branch yet, so the isochronous stuff won't work! :(

I am really busy with other stuff right now, but I'll try to find out 
how hard a back-port might be...

I'm not sure why 2.4 is causing you so much trouble, I'm actually using 
2.4 with the SVN trunk myself. Perhaps some very recent changes to the 
Makefile system are at fault. You may want to try mixing the Makefiles 
from the linux-2.4 branch with the trunk code (there should be no 
differences between the actual compilation steps on 2.4 and 2.5; it's 
just the Linux kernel build system that has changed).

Dan




