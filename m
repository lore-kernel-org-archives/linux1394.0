Message-ID: <438C09F6.1080106@s5r6.in-berlin.de>
From: Stefan Richter <stefanr@s5r6.in-berlin.de>
MIME-Version: 1.0
Subject: Re: Hotplug, 1394, and security
References: <20051125213209.GZ20781@conscoop.ottawa.on.ca> <43879E4F.1040109@s5r6.in-berlin.de> <20051127052836.GD20781@conscoop.ottawa.on.ca> <4389B72A.2040804@s5r6.in-berlin.de> <20051128223003.GO20781@conscoop.ottawa.on.ca> <438B9BE3.3070200@s5r6.in-berlin.de> <20051129054308.GS20781@conscoop.ottawa.on.ca>
In-Reply-To: <20051129054308.GS20781@conscoop.ottawa.on.ca>
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Mon Nov 28 23:59:02 2005
Content-Type: text/plain; charset=us-ascii; format=flowed
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Jody McIntyre <scjody@modernduck.com>
Cc: Freebob-devel <freebob-devel@lists.sourceforge.net>, linux-hotplug-devel@lists.sourceforge.net, 1394 devel <linux1394-devel@lists.sourceforge.net>

Jody McIntyre wrote:
> On Tue, Nov 29, 2005 at 01:08:03AM +0100, Stefan Richter wrote:
>>>Sure, but as far as I know, non-root processes do not need any access to
>>>other PCs on the bus.
>>
>>This means furthermore that only privileged users (e.g. root) should be 
>>allowed to add unit directories to the local configROM, or generally to 
>>manipulate the ROM.
> 
> I don't see how one follows from the other, but yes, that was my
> intent.

Otherwise, AV/C entries or the like could be added which would weaken 
access restrictions to the local node.
-- 
Stefan Richter
-=====-=-=-= =-== ===-=
http://arcgraph.de/sr/



