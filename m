Message-ID: <44195560.5040700@s5r6.in-berlin.de>
From: Stefan Richter <stefanr@s5r6.in-berlin.de>
MIME-Version: 1.0
Subject: Re: [RFC] Broken SBP-2 devices
References: <m33bhll3k9.fsf_-_@localhost.localdomain>	<4416B19F.7040601@s5r6.in-berlin.de> <m3mzfq8uze.fsf@localhost.localdomain>
In-Reply-To: <m3mzfq8uze.fsf@localhost.localdomain>
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Thu Mar 16 04:10:06 2006
Content-Type: text/plain; charset=us-ascii
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Mathieu Chouquet-Stringer <ml2news@free.fr>
Cc: linux1394-devel@lists.sourceforge.net

Mathieu Chouquet-Stringer wrote:
> Alright tested 2.6.12 and 2.6.13 on my laptop and it's a no go because udev
> doesn't even start (complains the kernel is too old for this version of
> udev) so everything is messed up. I'll try on the sparc...

Can't you even boot into single user mode or another low bootlevel?
After all we are merely interested in sd_mod's dmesg output after sbp2
logged into the iPod.
-- 
Stefan Richter
-=====-=-==- --== =----
http://arcgraph.de/sr/



