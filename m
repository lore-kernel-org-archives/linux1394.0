Message-Id: <200303272057.h2RKuurw021255@hirsch.in-berlin.de>
From: Stefan Richter <stefanr@s5r6.in-berlin.de>
Subject: Re: nodemgr in linux-2.4 = broken
In-Reply-To: <1048722020.9511.167.camel@localhost>
MIME-Version: 1.0
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Thu Mar 27 12:58:08 2003
Content-Type: TEXT/plain; charset=us-ascii
Content-Transfer-Encoding: 8bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: linux1394-devel@lists.sourceforge.net

>> Guys, nodemgr in linux-2.4 is seriously broken. It is causing lots of
>> crashes when inserting/removing the ohci1394 driver. [...]
> I have noticed this too, and why I am using a slighter older revision at
> the client in Florida--my ohci1394.c reports Rev 810. I applied my
> nodemgr/sbp2 logical unit patch to this revision, and it is stable. I
> think we should start looking at diffs after Rev 810. [...]

This is not what I observe here. I see a specific problem in the
nodemgr that is *very* old. This particular problem is obviously
the same in Rev 5xx, 7xx, 8xx. I plan to look into this since I
have the opportunity to provoke this problem with a certain
combination of the hardware I have here. That is I know how to
raise the probability of kernel oopses. (But I'm handicapped by
lack of spare time, of specs, and of insight into the drivers.)
-- 
Stefan Richter
-=====-=--== --== ==-==
http://arcgraph.de/sr/




