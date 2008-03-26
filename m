Message-ID: <47EA8DA0.3090507@s5r6.in-berlin.de>
Date: Wed, 26 Mar 2008 18:53:36 +0100
From: Stefan Richter <stefanr@s5r6.in-berlin.de>
MIME-Version: 1.0
Subject: Re: firecontrol/gscanbus and juju stack
References: <20080326151015.GA11176@frolo.macqel>	<200803261123.19576.jwilson@redhat.com>	<20080326154231.GA14763@frolo.macqel>
	<200803261152.48466.jwilson@redhat.com>
In-Reply-To: <200803261152.48466.jwilson@redhat.com>
Content-Type: text/plain; charset=ISO-8859-1
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Jarod Wilson <jwilson@redhat.com>
Cc: linux1394-devel@lists.sourceforge.net, Philippe De Muyter <phdm@localhost>

Jarod Wilson wrote:
> On Wednesday 26 March 2008 11:42:31 am Philippe De Muyter wrote:
>> I see only the foloowing devices in /dev :
>> crw-rw---- 1 root root 228,   0 2008-03-26 12:20 /dev/fw0
>> crw-rw---- 1 root root 228,   1 2008-03-26 12:20 /dev/fw1

That's correct if one camera or other device with active link is
connected.  /def/fw0 is usually the/a local node.  Nodes without active
link, such as repeaters, don't show up as /dev/fw*.  Nor are there extra
device files for units on devices.  But there are separate entries for
devices as well as for their units in /sys/bus/firewire/devices/.

>> and I have only the following modules loaded :
>> Module                  Size  Used by
>> firewire_ohci          18696  0
>> firewire_core          41512  1 firewire_ohci
>>
>> should I have more modules and/or dev entries
> 
> Nope, that should be it, it ought to be working. Maybe try strace'ing it and 
> see what open call is actually failing. It really sorta sounds like its an 
> old stack libraw1394 still in place.

Yes, "strace firecontrol" may already hold the answer.
-- 
Stefan Richter
-=====-==--- --== ==-=-
http://arcgraph.de/sr/



