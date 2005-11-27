Message-ID: <4389C6EE.1070800@s5r6.in-berlin.de>
From: Stefan Richter <stefanr@s5r6.in-berlin.de>
MIME-Version: 1.0
Subject: Re: Addendum III (Promised: the last one :) Re: [PPC] 2.6.14.1: Loading
 FireWire disk fails. [ ... ]"
References: <20051113181401.GA3038@localhost> <20051126204300.GB2901@localhost> <20051126221454.GD2901@localhost>
In-Reply-To: <20051126221454.GD2901@localhost>
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Sun Nov 27 06:49:01 2005
Content-Type: text/plain; charset=us-ascii; format=flowed
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Wolfgang Pfeiffer <roto@gmx.net>
Cc: linux1394-devel@lists.sourceforge.net

Wolfgang Pfeiffer wrote on 2005-11-26:
> On Sat, Nov 26, 2005 at 09:43:00PM +0100, Wolfgang Pfeiffer wrote:
>>On Sun, Nov 13, 2005 at 07:14:01PM +0100, Wolfgang Pfeiffer wrote:
>>>Without the mentioned workaround: Firewire dead-ends on 2.6.14.1.

Still, could you generate an "excessive debug" log under 2.6.14.x for a 
failing session?

>>>Works as expected on 2.6.12 without extra params for "modprobe ieee1394"
>>
>>At least at the very most of the time, IIRC, it worked on 2.6.12. 
> 
> More precise: The versions before 2.6.14x were working with
> Firewire. I didn't use 2.6.13, IIRC. I used very shortly 2.6.14, and I
> switched quickly to 2.6.14.1, so I probably didn't have time enough to
> see any bug on 2.6.14 ... :)

The fact that removal of this certain patch made it work confirms that 
it is basically an issue of 2.6.14 and later kernels.

We had a report in December 2004 about a device which could only be 
probed successfully if the ieee1394 driver issued a bus reset when a 
configROM read error occurred: 
http://marc.theaimsgroup.com/?l=linux1394-user&m=110289919113954
The report was for Linux 2.4 but it certainly applied to the then 
current 2.6 drivers as well. Maybe your device has a similarly special 
behaviour, with the added curiosity that there must be a read request to 
the device before the reset occurs, for whatever incomprehensible 
reason. Of course a forced bus reset is very certainly not the really 
correct solution.

(BTW, please keep linux1394-devel CCed even if you don't chose to 
subscribe. Nevertheless thanks for the report.)
-- 
Stefan Richter
-=====-=-=-= =-== ==-==
http://arcgraph.de/sr/



