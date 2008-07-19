Message-ID: <4881F7B7.1080107@s5r6.in-berlin.de>
Date: Sat, 19 Jul 2008 16:18:31 +0200
From: Stefan Richter <stefanr@s5r6.in-berlin.de>
MIME-Version: 1.0
Subject: Re: how to specify partition information of a storage device on 1394
	bus
References: <27dd34e60807180227p447d8231y54d1f5274a502659@mail.gmail.com>	<48807E46.5070609@s5r6.in-berlin.de>	<1216389601.31402.43.camel@sxpert.obs.ujf-grenoble.fr>	<1216409343.2970.16.camel@godzilla>	<27dd34e60807181251h7c3d7f98r55b4fd9f7a036341@mail.gmail.com>	<tkrat.95aa8db66624eba8@s5r6.in-berlin.de><27dd34e60807181414g3f05a5ccwc95b58f5b6356c2e@mail.gmail.com>	<48810E5A.7050306@s5r6.in-berlin.de>
	<002701c8e933$8f08ed70$9c03b988@bl3pc156>
In-Reply-To: <002701c8e933$8f08ed70$9c03b988@bl3pc156>
Content-Type: text/plain; charset=ISO-8859-1; format=flowed
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Li-Juen Hwang <lwen@ampex.com>
Cc: Linux1394-Devel <linux1394-devel@lists.sourceforge.net>

Li-Juen Hwang wrote:
>     Now, we want to support multiple partitions of the device. How can
>     i specify the parition information (such as partition number) so that
>     Window knows it's a multiple partition disk?
>     I looked the entries of CSR and configuration ROM for a possible candidate,
>     but can't find a good one to try.

You would put such information into the configuration ROM if you wanted 
to implement multiple _Logical Units_.  These would be used by the 
initiator as separate disk drives.

But information about multiple _partitions on the same disk drive_ are 
not included in the config ROM.  Partitions are described in the 
partition table on the disk.  I.e. this is simply information written to 
certain blocks on the disk and read from these blocks by the initiator, 
just like it writes and read any other blocks.

So, for example, you would use a disk partitioning tool (for example 
fdisk, running on the initiator) to create the partition table and the 
partitions on the disk. Or you could copy an image of another disk into 
your target's backing store before you connect the target to an initiator.
-- 
Stefan Richter
-=====-==--- -=== =--==
http://arcgraph.de/sr/



