Message-ID: <41CBEEFF.5070505@s5r6.in-berlin.de>
From: Stefan Richter <stefanr@s5r6.in-berlin.de>
Reply-To: linux1394-devel@lists.sourceforge.net
MIME-Version: 1.0
Subject: Re: [SVN-Commits] rev 1239 - trunk
References: <E1CcD7N-0006au-Md@bristol.swissdisk.com>	 <41CB6383.6010300@s5r6.in-berlin.de> <1103854707.3839.9.camel@kino.dennedy.org>
In-Reply-To: <1103854707.3839.9.camel@kino.dennedy.org>
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Fri Dec 24 02:50:08 2004
Content-Type: text/plain; charset=us-ascii
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: linux1394-devel@lists.sourceforge.net

Dan Dennedy wrote:
> On Fri, 2004-12-24 at 01:32 +0100, Stefan Richter wrote:
>> I have linux-2.6.10-rc3 on Mandrake 9.2 here, without udev. Since rev 
>> 1239, raw1394 cannot be loaded anymore. "modprobe raw1394" just exits 
>> silently. Is this behaviour expected?
...
> It is possible there are a few lines printed, whether
> successful or not, and there are a few fail points where nothing could
> be printed in kernel log. Does dmesg report anything? I assume not since
> you said "silent."

There is a log message from devfs, something like "cannot append to
parent", but I am not sure right now whether it appears always or only
sometimes. /dev/raw1394 exists, it is just that the "...initialized"
message is missing and that raw1394 is not present in the kernel
afterwards, which is of course also noted by libraw1394 apps. Modprobe
innocently exits with $? = 0.

> Whether you run udev or not should not make a
> difference since that is a userspace thing.

I thought so.

> I need to test against the latest kernel, been testing on 2.6.9 thus
> far.

I will look into it later today, was just not sure whether I made a
stupid administrative mistake. I replaced 2.6.8.1 by 2.6.10-rc3 just
yesterday. Thanks,
-- 
Stefan Richter
-=====-=-=-- ==-- ==---
http://arcgraph.de/sr/



