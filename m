Message-ID: <3DCE3B25.1000901@goingware.com>
From: "Michael D. Crawford" <crawford@goingware.com>
MIME-Version: 1.0
Subject: Re: Turning off buffer cache for a drive
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Sun Nov 10 02:53:02 2002
Content-Type: text/plain; charset=us-ascii; format=flowed
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: linux1394-devel@lists.sourceforge.net

Thanks for the info.

Yes, I am starting to think the problem is at least partly that my drive's 
cache is not being flushed, rather than a problem with my kernel buffer cache.

After a little googling around, I figured out that the program you mention is 
"sg_dd" and its source is available at:

http://www.torque.net/sg/index.html#Utilities:%20sg_utils%20and%20sg3_utils

There is also a "sgp_dd" which is multithreaded.

I'll try that out in a little bit.

Best,

Michael D. Crawford
GoingWare Inc. - Expert Software Development and Consulting
http://www.goingware.com/
crawford@goingware.com

     Tilting at Windmills for a Better Tomorrow.




