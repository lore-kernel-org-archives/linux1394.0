Subject: Re: Interrupt sharing causing I/O errors when writing to Firewire IDE 
 disks?
In-Reply-To: Message from Justin Cormack <justin@street-vision.com> 
   of "22 Oct 2003 12:34:54 BST." <1066822494.1336.96.camel@lotte.street-vision.com> 
References: <20031021141448.W70594@newt.phys.unsw.edu.au> 
 <20031021143833.GD518@phunnypharm.org> <E1AC3th-0000X0-00@jelly.buzzard.me.uk>
   <1066822494.1336.96.camel@lotte.street-vision.com>
Mime-Version: 1.0
From: Jonathan Buzzard <jonathan@buzzard.me.uk>
Message-Id: <E1ACHjW-00019c-00@jelly.buzzard.me.uk>
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Wed Oct 22 06:42:08 2003
Content-Type: text/plain; charset=us-ascii
Content-Transfer-Encoding: 8bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: linux1394-devel@lists.sourceforge.net
Cc: linux1394-user@lists.sourceforge.net

justin@street-vision.com said:
> Sounds like your sbp2 adaptor may not have support for LBA48. Was it
> sold with a 250GB drive? 

No it does, it is a Lacie d2 thingy specifically sold with a 250GB
drive in it.

> Otherwise try a sensible filesystem, like ext2 and see if that works -
> I am not sure FAT works on very large partitions. But it sounds like
> the symptoms of LBA48 not being there. 

Not really, because it is fine under Windows 2000. FAT may indeed not
work well on very large partitions, but this drive needs to be
shared between Linux and Windows so my hands are somewhat tied.

JAB.


-- 
Jonathan A. Buzzard                 Email: jonathan (at) buzzard.me.uk
Northumberland, United Kingdom.       Tel: +44 1661-832195





