Message-ID: <4274382D.2010208@s5r6.in-berlin.de>
From: Stefan Richter <stefanr@s5r6.in-berlin.de>
MIME-Version: 1.0
Subject: miscellaneous observations
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Sat Apr 30 19:01:08 2005
Content-Type: text/plain; charset=us-ascii; format=flowed
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: linux1394-devel@lists.sourceforge.net

Hi all,

a month ago Olaf Hering's small patch to sr_mod from October 
(http://marc.theaimsgroup.com/?l=linux1394-devel&m=109862922621832&w=2) 
which aims to make SBP-2 CD-ROMs hotpluggable again resurfaced again at 
linux1394-user. I still did not manage to test it yet... Anyway, the sad 
reality is, _any_ SBP-2 devices are practically not hotpluggable anymore.

I am running vanilla Linux 2.6.11.x + our trunk (kept up to date), but 
the same is to say about Linux 2.6.10 + linux1394 rev 1241 and probably 
several older combinations. I mostly used a single SBP-2 device at once 
during the past months, thus the problem was not that apparent to me.

I just put a second host adapter card to my Linux 2.6 PC (TSB82AA2, 
1394b) and added two different 1394b harddisks two my small collection 
of SBP-2 devices. All that and my older gadgets are basically useless if 
tried to use them in combination. The only positive aspect is, all the 
devices behave subtly different which enables me to study different ways 
to break the drivers (some day, when I have time to waste).

Misc bits:
- "modprobe -r eth1394" goes straight into D state (sleeps 
uninterruptible). I don't know whether this would also happen with only 
one card. I disabled IP 1394 support for now and do not plan to 
investigate this.
- By plugging/ unplugging SBP-2 devices (here: harddisks mainly) you 
always risk a mess in the scsi subsystem. Nodemgr often falls into D 
sleep. "modprobe -r sbp2"? Forget it. This is not related to my adding 
the 2nd card; it happened before, too.
- An INIC-2430 based 2.5" enclosure, when subjected to "hdparm -tT" at 
the 1394b card, only provokes two aborted read(10) commands, nothing 
else. It works on my 1394a card though.
- An OXUF922 based 3.5" enclosure yields 17 MB/s at the 1394b card but 
34 MB/s at the 1394a card (with hdparm, after lowering the gap count). 
The 1394b card is just a 32bit PCI card and will probably not operate as 
fast as S800 would allow, however it should still be faster than the 
1394a card. (The 1394b card is no-name and was not as pricey as most 
1394b adpaters. Maybe it was a bad choice.)

Sorry for the rant. I will try not to complain anymore before I managed 
to really learn what is going on. :-)
-- 
Stefan Richter
-=====-=-=-= -=-= ----=
http://arcgraph.de/sr/

We have nothing to lose but our daisy chains and an HPSB to gain!



