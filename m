Message-Id: <200401272121.i0RLLZKu017384@einhorn.in-berlin.de>
From: Stefan Richter <stefanr@s5r6.in-berlin.de>
Subject: Re: sbp2 device management(?) messed up in trunk
MIME-Version: 1.0
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Tue Jan 27 13:28:46 2004
Content-Type: TEXT/plain; charset=us-ascii
Content-Transfer-Encoding: 8bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: linux1394-devel@lists.sourceforge.net

On 27 Jan, To: linux1394-devel@lists.sourceforge.net wrote:
> On 27 Jan, I wrote:
>> - sbp2 fails to reconnect/ re-login with a 911 based bridge
>     ...after a bus reset occured...

I just noticed that bus resets artificially triggered by gscanbus
seem to cause no harm (i.e. sbp2 reconnects to the device after
bus resets without changes of bus topology). The problem is with
bus resets caused by removals/ additions of other nodes (SBP-2
nodes or even a dumb hub).

>>   (problem seems to be much less pronounced, but not absent,
>>   with two other bridges, problem was reported by other people
>>   at linux1394-user as well);

The symptom occured now (again) with one of the more stable
devices, a TI based bridge. I.e. the problem indeed exists also
with other bridges than that 911 bridge but is less pronounced.

>> - sbp2 is not noticed about disconnected nodes, a reconnect to
>>   the removed device is tried instead.

Since I have currently only one host to test with linux 2.6, I
checked yet again that these problems do not exist under linux
2.4 on the very same machine.
-- 
Stefan Richter
-=====-=-=-- ---= ==-==
http://arcgraph.de/sr/




