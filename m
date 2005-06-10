Message-ID: <42A93C15.8040804@s5r6.in-berlin.de>
From: Stefan Richter <stefanr@s5r6.in-berlin.de>
Reply-To: linux1394-devel@lists.sourceforge.net
MIME-Version: 1.0
Subject: Re: SBP-2 target implementation
References: <5b45756a0506091219539cb86b@mail.gmail.com> <1118369002.11650.5.camel@localhost.localdomain>
In-Reply-To: <1118369002.11650.5.camel@localhost.localdomain>
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Fri Jun 10 00:10:31 2005
Content-Type: text/plain; charset=us-ascii; format=flowed
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: linux1394-devel@lists.sourceforge.net

Steve Kinneberg wrote:
> On Thu, 2005-06-09 at 22:19 +0300, Hani Mustafa wrote:
>>2) _If_ we are going to go for run-time configuration then
>>config_roms.c need to be made more dynamic (since I'm currently using
>>a static declaration like ip1394).
> 
> A while ago I coded up an addition to raw1394 that allows userspace
> programs to add entries to the ConfigROM as well as remove/modify the
> entries that the application added.  The kernel side should already be
> in place.  I don't know if libraw1394 has been updated to include the
> new API or not.

The current libraw1394 can get the ROM image and exchange it by a new image.

As far as I understood, the ieee1394 driver of Linux 2.6 contains and 
exposes all functions that are necessary to add single ROM entries from 
kernelspace during runtime. I think the ip1394 entry is already added in 
this manner; it just happens that this is already done when ieee1394 is 
loaded instead of when eth1394 is loaded AFAIU.
-- 
Stefan Richter
-=====-=-=-= -==- -=-=-
http://arcgraph.de/sr/



