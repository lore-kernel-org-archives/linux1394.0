Message-Id: <200210212234.g9LMYbTE030108@hirsch.in-berlin.de>
From: Stefan Richter <stefanr@s5r6.in-berlin.de>
Subject: Re: Still EXPERIMENTAL?
In-Reply-To: <3DB4560F.3080705@ict.tuwien.ac.at>
MIME-Version: 1.0
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Mon Oct 21 15:35:03 2002
Content-Type: TEXT/plain; charset=us-ascii
Content-Transfer-Encoding: 8bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: linux1394-devel@lists.sourceforge.net

On 21 Oct, Manfred Weihs wrote:
> Ben Collins wrote:
>> Who else thinks it's time we took ourselves out of EXPERIMENTAL?
> [...] but still it somtimes 
> freezes my machine. That problem occurs since I work with 1394 (which is 
> almost three years now), but unfortunately I was not yet able to track 
> down the bug. I have a large network with some repeaters and perhaps 
> broken devices, [...]

I just compiled rev 633 and tested it with up to 5 nodes (host,
hub, up to 3 sbp2 devs). After the cable has been pulled and
plugged back into the host a number of times, the machine locked
up hard (if there were last log messages, I could not see them) a
at the first attempt. At the second, at least [SysRq] did still
react. --- Such things happen more often the larger the network
is and the more repeatedly the plugin-plugout sport is done, but
it may also happen with a 2-node topology (or even 1 node?) just
after the low-level driver initialized, very rarely of course.


Another, more specific issue: Cardbus 1394 cards are not fully
functional yet. Well, their functionality is actually a superset
of that of PCI 1394 cards already (hotplug insertion works), but
suspend/resume and hot ejection can bring the whole system down.
The Cardbus issue alone is of course not that significant that
the ieee1394 driver suite is to be labeled 'experimental' as a
whole just because of this one.
-- 
Stefan Richter
-=====-=--=- =-=- =-==-
http://arcgraph.de/sr/




