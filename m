Message-ID: <432B4EE8.5020709@s5r6.in-berlin.de>
From: Stefan Richter <stefanr@s5r6.in-berlin.de>
MIME-Version: 1.0
Subject: Re: Fw: [2.6.13] ieee1394: sbp2: aborting sbp2 command
References: <20050904141732.2e8f108c.akpm@osdl.org> <431B8C00.1000008@s5r6.in-berlin.de> <200509051123.47286.lkml@kcore.org> <43237151.3010701@s5r6.in-berlin.de>
In-Reply-To: <43237151.3010701@s5r6.in-berlin.de>
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Fri Sep 16 16:03:26 2005
Content-Type: text/plain; charset=us-ascii; format=flowed
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: linux1394-devel@lists.sourceforge.net
Cc: Jan De Luyck <lkml@kcore.org>, Andrew Morton <akpm@osdl.org>

I wrote on 2005-09-11:
> Jan De Luyck wrote:
>> I'm seeing around 10MByte/s, no more 'aborting sbp2 command' messages. 
>> It works perfectly, just slow.
> 
> I get less than 10 MB/s at average too (with huge variation), copying 
> large files with rsync from an IDE harddisk to an SBP-2 disk, both 7200 
> rpm ones with reiserfs. Hdparm shows 50 MB/s on that device though. 

PS: That was on a 90% full disk. #-)
With the disk only half full, the same procedure yields 15...20 MB/s.
-- 
Stefan Richter
-=====-=-=-= =--= =---=
http://arcgraph.de/sr/



