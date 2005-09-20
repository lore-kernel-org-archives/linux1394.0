Message-ID: <4330A27B.9010209@s5r6.in-berlin.de>
From: Stefan Richter <stefanr@s5r6.in-berlin.de>
MIME-Version: 1.0
Subject: Re: [PATCH 2.6.14-rc1 0/13] ieee1394: fixes and cleanups
References: <200509172308.j8HN8ZcH030215@einhorn.in-berlin.de> <20050920213121.GB1114@conscoop.ottawa.on.ca> <43309010.6010205@s5r6.in-berlin.de>
In-Reply-To: <43309010.6010205@s5r6.in-berlin.de>
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Tue Sep 20 17:02:03 2005
Content-Type: text/plain; charset=us-ascii; format=flowed
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: linux1394-devel@lists.sourceforge.net

I promised:
> to produce a patch against the then latest -rc or -rc-mm with these 
> changes as soon as I have the time;

Also on my to-do list: Complete the small patch that adds support for 
link speed < phy speed || 1394b phy < S800; figure out what the 
underlying cause of the problem is that the disable_irm workaround and 
patch 5/13 address; and more.
-- 
Stefan Richter
-=====-=-=-= =--= =-=-=
http://arcgraph.de/sr/



