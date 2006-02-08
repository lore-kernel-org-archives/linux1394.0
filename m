Message-ID: <43EA5340.5070901@s5r6.in-berlin.de>
From: Stefan Richter <stefanr@s5r6.in-berlin.de>
MIME-Version: 1.0
Subject: Re: firewire driver development
References: <43E9F260.808@papillon.ru>
In-Reply-To: <43E9F260.808@papillon.ru>
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Wed Feb  8 12:25:04 2006
Content-Type: text/plain; charset=us-ascii; format=flowed
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Rumjantsev Egor <rumjantsev@papillon.ru>
Cc: linux1394-devel@lists.sourceforge.net

Rumjantsev Egor wrote:
> Please help me to solve some problems which appears in process of 
> developing of driver for my hardware. Kernel version is 2.4.29
...
> In add_host function i receive pointer to hpsb_host structure and i see 
> that there are some nodes on the bus and their SelfId packets but i 
> don't understand how to get Config ROM of this devices. And one more 
> question is there ability to get Config ROM without making bus request ?

The 1394 drivers use a common Config ROM cache. At first ieee1394's 
nodemgr daemon fetches the ROM and parses root directory and unit 
directories, then binds matching protocol drivers to unit directories. 
Protocol drivers may parse the ROM for additional information. An 
example is sbp2; see sbp2_parse_unit_directory().

> Also i'll be very grateful  for  some  examples code of such  drivers.

Just check the existing high-level drivers. There is also an out-of-tree 
driver called dfg1394 which might be an example for what you want to do: 
http://sourceforge.net/projects/video-2-1394/
This driver does not rely on nodemgr to find proper nodes; instead it 
parses all existing nodes for specifier and version. See dfg1394_firewire.c.

However I agree with Matthias that much can be implemented in userspace 
on top of libraw1394 and accompanying libs. Two drawbacks of a userspace 
implementation:
  - We don't have a ISO/IEC 13213 library yet, or at least I am not aware
    of any.
  - The kernel does not export its ROM cache to userspace. I.e. userspace
    agnets have to fetch it themselves and don't have a standard way to
    share the ROM image.
But people are working on it or are at least planning to do so eventually.

In case you consider to distribute your software, be aware that no new 
drivers whose functionality could be implemented in userspace will be 
accepted for mainline Linux 2.6 and no new drivers at all for mainline 
Linux 2.4.
-- 
Stefan Richter
-=====-=-==- --=- -=---
http://arcgraph.de/sr/



