Message-ID: <43237151.3010701@s5r6.in-berlin.de>
From: Stefan Richter <stefanr@s5r6.in-berlin.de>
MIME-Version: 1.0
Subject: Re: Fw: [2.6.13] ieee1394: sbp2: aborting sbp2 command
References: <20050904141732.2e8f108c.akpm@osdl.org> <431B8C00.1000008@s5r6.in-berlin.de> <200509051123.47286.lkml@kcore.org>
In-Reply-To: <200509051123.47286.lkml@kcore.org>
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Sat Sep 10 16:51:05 2005
Content-Type: text/plain; charset=us-ascii; format=flowed
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: linux1394-devel@lists.sourceforge.net
Cc: Jan De Luyck <lkml@kcore.org>, Andrew Morton <akpm@osdl.org>

Jan De Luyck wrote:
> On Monday 05 September 2005 02:06, Stefan Richter wrote:
>>>Using the sbp2 module with serialize_io=1 fixes the problem,
>>Then it is more likely the fault of the bridge's firmware.
> 
> As I thought. Doesn't Genesys make any decent bridges?
> 
>>>but it's also quite slow.
>>How slow? Are there still 'aborting sbp2 command' messages?
> 
> I'm seeing around 10MByte/s, no more 'aborting sbp2 command' messages. It 
> works perfectly, just slow.

I get less than 10 MB/s at average too (with huge variation), copying 
large files with rsync from an IDE harddisk to an SBP-2 disk, both 7200 
rpm ones with reiserfs. Hdparm shows 50 MB/s on that device though. 
(It's an S800 1394b disk.)

If your 10 MB/s are over a filesystem, then you are seing the usual 
overheads. But if the value came from hdparm, then it's perhaps still an 
issue with the firmware.
-- 
Stefan Richter
-=====-=-=-= =--= -=-==
http://arcgraph.de/sr/



