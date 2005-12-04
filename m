Message-ID: <4392B913.4010205@s5r6.in-berlin.de>
From: Stefan Richter <stefanr@s5r6.in-berlin.de>
MIME-Version: 1.0
Subject: Re: Addendum III (Promised: the last one :) Re: [PPC] 2.6.14.1: Loading
 FireWire disk fails. [ ... ]"
References: <20051126204300.GB2901@localhost> <20051126221454.GD2901@localhost> <4389C6EE.1070800@s5r6.in-berlin.de> <20051127171731.GA2899@localhost> <438A4476.9010601@s5r6.in-berlin.de> <20051129232728.GA3267@localhost> <438D6611.4030000@s5r6.in-berlin.de> <20051130191603.GA2891@localhost> <20051130195020.GB2891@localhost> <438E1468.3090506@s5r6.in-berlin.de> <20051130215456.GE2891@localhost>
In-Reply-To: <20051130215456.GE2891@localhost>
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Sun Dec  4 01:40:02 2005
Content-Type: text/plain; charset=us-ascii; format=flowed
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Wolfgang Pfeiffer <roto@gmx.net>
Cc: linux1394-devel@lists.sourceforge.net

Wolfgang Pfeiffer wrote on 2005-11-30:
> On Wed, Nov 30, 2005 at 10:06:48PM +0100, Stefan Richter wrote:
>>>But in the end I don't know whether the "unknown" output above is
>>>related to the SCSI disk here at all ...
>>
>>Is there a 3rd device except the Powerbook and the Disk?
> 
> A 3rd device attached connected to the one Firewire connector? No.
> 
>>So far I assumed you had a hub,
[...]
>>However there are also devices which have a built-in hub. These
>>show up as two nodes while one would expect to see only one node.

Actually I have one of those devices too. It is an older portable CD-RW, 
a SmartDisk VST FWCDRW-V8. And guess what: It suffers from the exact 
same problem like your Datafab MD2-FW2. I don't use it very often so I 
found it out when I tested right now. Thanks for pointing me into the 
right direction. :-)

The device is recognized either with disable_irm=1 or if another bus 
reset is forced after the devices was connected, using gscanbus. 
(Strangely enough, a bus reset from 1394commander doesn't help.)

Now back to creating the patch...
-- 
Stefan Richter
-=====-=-=-= ==-- --=--
http://arcgraph.de/sr/



