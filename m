Message-ID: <43881717.2090101@s5r6.in-berlin.de>
From: Stefan Richter <stefanr@s5r6.in-berlin.de>
MIME-Version: 1.0
Subject: Re: oops in _csr1212_destroy_keyval
References: <20051125050902.30132.qmail@web33512.mail.mud.yahoo.com>
In-Reply-To: <20051125050902.30132.qmail@web33512.mail.mud.yahoo.com>
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Sat Nov 26 00:06:02 2005
Content-Type: text/plain; charset=us-ascii; format=flowed
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: linux1394-devel@lists.sourceforge.net
Cc: "Phani Babu G." <phani_babu_99@yahoo.com>

Phani Babu G. wrote:
>   I have upgraded to revision 1233 and i dont see the kernel panic
> any more.  The latest revision seems to be 1334; are these fixes
> available for  config-rom-2.4 branch also or its obselte now?

config-rom-2.4 is no longer actively maintained. That's mainly because 
it is a feauture update to Linux 2.4, and that has been feature frozen 
for some time now.

Alas it is hard to tell without linux1394.org's commit log which of the 
many updates of Linux 2.6's 1394 drivers would be applicable to 
config-rom-2.4 too. There was only one fix for Linux 2.4's 1394 drivers 
after rev1233 (iso reception fix by Keith Bengston) which could probably 
be applied to config-rom-2.4.

>   Is switching to linux-2.6 the only option?

Do not fix what is not broken. If it works for you now, stick with it.
-- 
Stefan Richter
-=====-=-=-= =-== ==-=-
http://arcgraph.de/sr/



