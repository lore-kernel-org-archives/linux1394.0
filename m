Message-ID: <421F29F6.2060905@s5r6.in-berlin.de>
From: Stefan Richter <stefanr@s5r6.in-berlin.de>
Reply-To: linux1394-devel@lists.sourceforge.net
MIME-Version: 1.0
Subject: Re: About speed of 800M card
References: <200502251021.j1PALDw12575@netlx010.civ.utwente.nl>
In-Reply-To: <200502251021.j1PALDw12575@netlx010.civ.utwente.nl>
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Fri Feb 25 05:44:26 2005
Content-Type: text/plain; charset=us-ascii
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: linux1394-devel@lists.sourceforge.net

Zhang Yuchen wrote:
> How do you measure the speed? Because 400M1394 card has a cycle time of
> 125us [...]
> when you dont transfer data in one cycle, the DMA controller will go
> to sleep.

You are speeking of isochronous transfers, aren't you?

>> -----Original Message-----
>> From: linux1394-devel-admin@lists.sourceforge.net 
>> [mailto:linux1394-devel-admin@lists.sourceforge.net] On 
>> Behalf Of Y. Yu
[...]
>>    Did anybody evaluate the 800M 1394 card speed? I found 
>> using raw1394 interface in single thread the 800M card can 
>> only sustain a speed less than 300Mbit/s. Comparing to Under 
>> Windows, using TCP/IP over 1394, also single thread, the same 
>> card can sustain a speed around 600Mbit/s.

He is speaking of Windows' IP over 1394 implementation (which is
obvioulsy using asynchronous transfers and adds TCP/IP overhead),
compared to an unknown application with unknown protocol on top of
Linux' raw1394.

Sounds like apples + oranges + unknown_fruit to me.
-- 
Stefan Richter
-=====-=-=-= --=- ==--=
http://arcgraph.de/sr/



