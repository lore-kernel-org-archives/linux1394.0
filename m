Message-ID: <4A0EBB13.1070504@s5r6.in-berlin.de>
Date: Sat, 16 May 2009 15:09:39 +0200
From: Stefan Richter <stefanr@s5r6.in-berlin.de>
MIME-Version: 1.0
Subject: Re: license statement in exported kernel header
References: <49B105F0.3040609@s5r6.in-berlin.de>
In-Reply-To: <49B105F0.3040609@s5r6.in-berlin.de>
Content-Type: text/plain; charset=ISO-8859-1; format=flowed
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Kristian Hoegsberg <krh@bitplanet.net>
Cc: linux1394-devel@lists.sourceforge.net, David Moore <dcm@acm.org>

I wrote on 2009-03-06:
> <linux/firewire-cdev.h> contains a note that it is licensed under GPL v2
> or later. [...]  the libdc1394 project prefers to
> carry a copy of this header in their own source distribution.  libdc1394
> is licensed under LGPL v2.1.

Maybe it's no issue at all.  Having a copy of the header file in the 
libdc1394 repo and source tarball (for convenience of the build process) 
doesn't make libdc1394 a derivative of the kernel.  I presume this is 
what counts regarding distribution of - and linking with - libdc1394. 
Closed -> not-a-bug.
-- 
Stefan Richter
-=====-=-=== -=-= -==-=
http://arcgraph.de/sr/



