Message-Id: <200402152139.i1FLd3kZ015758@einhorn.in-berlin.de>
From: Stefan Richter <stefanr@s5r6.in-berlin.de>
Subject: Re: Persistent devices using nodemgr with driver support
In-Reply-To: <20040214144201.GB594@phunnypharm.org>
MIME-Version: 1.0
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Sun Feb 15 13:43:02 2004
Content-Type: TEXT/plain; charset=us-ascii
Content-Transfer-Encoding: 8bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: linux1394-devel@lists.sourceforge.net

> it would also fix some race conditition we currently have
> in sbp2 (the scsi layer is not really setup well to allow what we are
> doing in sbp2, and no one else uses it like we do, which I think is sad,
> since it should be used that way).

Is the bigger picture missing in how Linux' SCSI is developed?

SCSI hotplugging and hotswapping have actually been in fashion on
other platforms since the 80s of the last century. And I am
certain that of all devices used today over Linux' SCSI layer,
both the device types that are in most frequent day-by-day use
(USB and 1394) as well as the device types that are the most
expensive and most critical (the big iron storage systems) demand
hotplug/ hotswap by nature.

I guess nobody ever cared to make a bullet list of requirements
for the SCSI layer.

Excuse the rant, CNR.
-- 
Stefan Richter
-=====-=-=-- --=- -====
http://arcgraph.de/sr/




