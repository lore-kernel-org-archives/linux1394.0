From: Manish Singh <manish.singh@oracle.com>
Subject: Re: Linux-Firewire based IDE Raid System
Message-ID: <20030527221358.GA7254@ca-server1.us.oracle.com>
Reply-To: Manish Singh <manish.singh@oracle.com>
References: <620C4224-8FF0-11D7-A050-003065E56E7E@deltaprime.com>
Mime-Version: 1.0
In-Reply-To: <620C4224-8FF0-11D7-A050-003065E56E7E@deltaprime.com>
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Tue May 27 15:18:05 2003
Content-Type: text/plain; charset=us-ascii
Content-Transfer-Encoding: 8bit
Content-Disposition: inline
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Laszlo Kiss <lkiss@deltaprime.com>
Cc: linux1394-devel@lists.sourceforge.net

On Mon, May 26, 2003 at 08:07:43PM -0700, Laszlo Kiss wrote:
> I'd like to ask those of you knowledgeable about the Firewire spec,
> whether it would be possible to create a Linux based storage solution
> that would simply appear to its users as if it was a Firewire drive.
> 
> I am interested in building a RAID storage solution on a PC platform
> running Linux that would appear to its users as if it was nothing but
> a beefy Firewire drive.
> 
> The RAID component would be based on the Adaptec 2400A hardware RAID
> PCI controller card. This card is known to work on Linux systems. Then
> add to the PC a Firewire interface card which presumable works with the
> Firewire drivers available on this site.
> 
> I envision the driver of the Adaptec 2400A card talking at the kernel
> level with the Firewire card driver directly. These connected drivers 
> would
> essentially perform protocol translation Firewire <--> RAID. The RAID
> storage would NOT need to appear to the local Linux system. In fact,
> I hope all I'd need is a netboot capable network card that loads just
> enough of the Linux system to accomplish the task at hand.
> 
> As the standards are evolving this solution could be evolved to cover
> Firewire 800, FibreChannel.
> 
> An equivalent off the shelf solution (w/o HDs) is about $2,500. A bit
> over my budget. However, if the necessary software is available GPL,
> such a beast would cost about $500-$700 (w/o HDs) depending on what PC
> motherboard hardware is being used.
> 
> Any input would be appreciated.

I've implemented this idea myself already, in fact. The code will go online
very soon, and is GPLed. It's all done in userspace.

More info to come, once the project goes on online.

-Manish



