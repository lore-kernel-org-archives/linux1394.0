Message-ID: <4323E6D4.3010105@s5r6.in-berlin.de>
From: Stefan Richter <stefanr@s5r6.in-berlin.de>
MIME-Version: 1.0
Subject: Re: Fw: [2.6.13] ieee1394: sbp2: aborting sbp2 command
References: <20050904141732.2e8f108c.akpm@osdl.org> <431B8C00.1000008@s5r6.in-berlin.de> <200509051123.47286.lkml@kcore.org> <43237151.3010701@s5r6.in-berlin.de>
In-Reply-To: <43237151.3010701@s5r6.in-berlin.de>
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Sun Sep 11 01:13:08 2005
Content-Type: text/plain; charset=us-ascii; format=flowed
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: linux1394-devel@lists.sourceforge.net
Cc: Jan De Luyck <lkml@kcore.org>, Andrew Morton <akpm@osdl.org>

I wrote:
> Jan De Luyck wrote:
>> Doesn't Genesys make any decent bridges?
>> I'm seeing around 10MByte/s, no more 'aborting sbp2 command' messages. 
>> It works perfectly, just slow.
> 
> I get less than 10 MB/s at average too (with huge variation), copying 
> large files with rsync from an IDE harddisk to an SBP-2 disk, both 7200 
> rpm ones with reiserfs.

BTW, both disks are the same mechanism. Both are mounted with noatime 
and notail. Both are filled to about the same extent.

> Hdparm shows 50 MB/s on that device though. (It's an S800 1394b disk.)

...and 60 MB/s on the internal one.

> If your 10 MB/s are over a filesystem, then you are seing the usual 
> overheads. But if the value came from hdparm, then it's perhaps still an 
> issue with the firmware.

But rsync is more than doubly as fast when copying from the SBP-2 disk 
to the IDE disk. So there might be ways to tune this. The SBP-2 disk is 
obviously forced to move the head much more often.
-- 
Stefan Richter
-=====-=-=-= =--= -=-==
http://arcgraph.de/sr/



