Message-ID: <44DB70D9.5010801@s5r6.in-berlin.de>
Date: Thu, 10 Aug 2006 19:46:01 +0200
From: Stefan Richter <stefanr@s5r6.in-berlin.de>
MIME-Version: 1.0
Subject: Re: firewire issues w/ 2.6...
References: <44DB271B.1020000@lewis.ch> <44DB6C97.5090602@s5r6.in-berlin.de>
In-Reply-To: <44DB6C97.5090602@s5r6.in-berlin.de>
Content-Type: text/plain; charset=ISO-8859-1; format=flowed
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: michael@lewis.ch
Cc: linux1394-devel@lists.sourceforge.net, kylepablo@berkeley.edu

I wrote:
> Michael W. Lewis wrote:
>> I also keep getting "new" scsi host adapters. After two
>> hours its up to scsi24 (and /dev/sdx)!!!

PS: Increasing host numbers are normal and expected, as mentioned. 
Increasing device file names however happen only if the old device files 
were not closed by userspace (e.g. there are still partitions mounted at 
/dev/sd[a-w]) or if a driver still holds a reference on the old 
scsi_device when sbp2 tries to shut that device down. Sbp2 used to cause 
one or more problems of this kind itself in several Linux 2.6 releases 
until late 2005. Sbp2 in SuSE 10.1 should be clean of any of those older 
reference counting problems.
-- 
Stefan Richter
-=====-=-==- =--- -=-=-
http://arcgraph.de/sr/



