From: Martin Mueller <mm@sig21.net>
Message-ID: <20041022113354.GA24087@cicero.themm.org>
References: <3501.10.1.4.1.1098441323.squirrel@10.1.4.1>
Mime-Version: 1.0
In-Reply-To: <3501.10.1.4.1.1098441323.squirrel@10.1.4.1>
Subject: Re: Wrong harddisk detection by sbp2 module Seagate 200Gb disk
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Fri Oct 22 04:39:11 2004
Content-Type: text/plain; charset=us-ascii
Content-Transfer-Encoding: 8bit
Content-Disposition: inline
List-Id: <linux1394-devel.lists.sourceforge.net>
To: linux1394-devel@lists.sourceforge.net

On Fri, Oct 22, 2004 at 12:35:23PM +0200, Roalt Zijlstra wrote:
> If I do this on the firewire disk it shows me this:
>  Testkist1:/mnt# fdisk /dev/sdc
> 
>  The number of cylinders for this disk is set to 16709.
>  There is nothing wrong with that, but this is larger than 1024,
>  and could in certain setups cause problems with:
>  1) software that runs at boot time (e.g., old versions of LILO)
>  2) booting and partitioning software from other OSs
>     (e.g., DOS FDISK, OS/2 FDISK)
> 
>  Command (m for help): p
> 
>  Disk /dev/sdc: 137.4 GB, 137438952960 bytes
>  255 heads, 63 sectors/track, 16709 cylinders
>  Units = cylinders of 16065 * 512 = 8225280 bytes
> 
>    Device Boot      Start         End      Blocks   Id  System
>  /dev/sdc1               1       16709   134215011   83  Linux

You are using a sbp2 bridge which doesn't support LBA-48 adressing, so
you are limited to 127GB. There is nothing to be done in the drivers,
you need to upgrade the firmware of your sbp2 enclosure or use a newer
one.

bye
  MM



