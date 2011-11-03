Date: Thu, 3 Nov 2011 19:05:32 +0100
From: Stefan Richter <stefanr@s5r6.in-berlin.de>
Subject: Re: Changes to the FireWire kernel drivers in Linux 3.1
Message-ID: <20111103190532.33b42a22@stein>
In-Reply-To: <20111005235140.5597591a@stein>
References: <20111002125048.0fbe8d21@stein>
	<20111005235140.5597591a@stein>
Mime-Version: 1.0
Content-Type: text/plain; charset=US-ASCII
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: linux1394-user@lists.sourceforge.net
Cc: linux1394-devel@lists.sourceforge.net

On Oct 05 Stefan Richter wrote:
> PS, unrelated to the 1394 subsystem but related to 1394 storage devices:
> The last few kernel releases had multiple bugs WRT hot removal of hard
> disks, CD ROM drives, card readers and so on.  The word is that the last
> known one of these bugs has been fixed in 3.1-rc9 from yesterday.

Not true.  Sadly, the Linux block layer remains buggy WRT device removal.
AFAIU a thorough rework of the block layer with introduction of proper
reference counting is required to get this class of bugs really fixed.
Considering that there was a steady, frequent stream of related bug reports
for about a year now, and presumed fix after presumed fix was applied
without ultimate progress in the matter, it is easy to make an estimate
how quick this is going to be resolved.

While I did not see a kernel panic anymore myself lately, processes and
kernel threads tend to fall into uninterruptible wait state if a storage
device is removed.

Note to self:  Always kill udisks-deamon before removing a CD-ROM drive or
a card reader, to reduce exposure to race conditions.
-- 
Stefan Richter
-=====-==-== =-== ---==
http://arcgraph.de/sr/



