Message-ID: <47D466A5.9000804@s5r6.in-berlin.de>
Date: Sun, 09 Mar 2008 23:37:25 +0100
From: Stefan Richter <stefanr@s5r6.in-berlin.de>
MIME-Version: 1.0
Subject: Re: optic fiber repeaters support status
References: <20080309220225.GA3411@netgate.macqel>	<47D460BB.8050705@php-site.de>
	<20080309221944.GA3863@netgate.macqel>
In-Reply-To: <20080309221944.GA3863@netgate.macqel>
Content-Type: text/plain; charset=ISO-8859-1; format=flowed
Content-Transfer-Encoding: 8bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Philippe De Muyter <phdm@localhost>
Cc: =?ISO-8859-1?Q?Matthias_H=E4nel?= <matthias@php-site.de>, linux1394-devel@lists.sourceforge.net

Philippe De Muyter wrote:
> On Sun, Mar 09, 2008 at 11:12:11PM +0100, Matthias Hänel wrote:
>> You probably need to adapt the arbitration gap count.
>> It's actually not implemented by libdc or libraw... You will have to write 
>> by raw1394_write some value
>> acording to the IEEE standard.
> 
> When and where ? :)

The ieee1394 drivers don't change the default (and maximum = safest) gap 
count of 63, hence there should be no problem.

Except if the camera itself implements bus manager and sets the gap 
count based on a table.  That would be wrong if 1394b repeaters are 
present, because the 1394a table is not suitable for the large repeater 
delays of most or all 1394b PHYs.

Philippe, does the camera act as bus manager?

If yes, try
# echo p 0x003f0000 | firecontrol

This should set the gap count back to 63.

An additional
# echo br short | firecontrol
should then motivate the ieee1394 stack to rescan the bus, although that 
shouldn't be necessary to get coriander going.  Although it's hard to 
tell what the camera would do _if_ it were a bus manager.  (Which I 
seriously doubt, but then I am clueless regarding the capabilities of 
IIDC cameras.)

(firecontrol has formerly been known as 1394commander.)
-- 
Stefan Richter
-=====-==--- --== -=--=
http://arcgraph.de/sr/



