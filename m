From: Ben Collins <bcollins@debian.org>
Subject: Re: BUG in hilevel
Message-ID: <20030403025913.GF28258@phunnypharm.org>
References: <20030401120122.254c7f97.unrau@papillon.ru> <3E8B3711.3070506@ict.tuwien.ac.at>
Mime-Version: 1.0
In-Reply-To: <3E8B3711.3070506@ict.tuwien.ac.at>
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Wed Apr  2 19:02:58 2003
Content-Type: text/plain; charset=us-ascii
Content-Transfer-Encoding: 8bit
Content-Disposition: inline
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Manfred Weihs <weihs@ict.tuwien.ac.at>
Cc: linux1394-devel@lists.sourceforge.net

On Wed, Apr 02, 2003 at 09:16:33PM +0200, Manfred Weihs wrote:
> Unrau Alexander wrote:
> >Im tried close my libraw-based application at time
> >exchanging it with device over libraw ARM-interface.
> >On this, system crashed!
> >
> >After long time debuging im find bug in hilevel.c
> >
> >In functions
> >hpsb_register_addrspace() and hpsb_unregister_addrspace()
> >
> >lines:
> >     write_lock_irq(&addr_space_lock);
> >     write_unlock_irq(&addr_space_lock);
> >need change to
> >     write_unlock_irqrestore(&addr_space_lock, flags);
> >     write_lock_irqsave(&addr_space_lock, flags);
> >because interrupts may be already disabled.
> >In particular functions
> >     raw1394.c:arm_register()
> >     raw1394.c:arm_unregister()
> >     raw1394.c:raw1394_release()
> >disable interrupt and call hpsb_register_addrspace() or
> >hpsb_unregister_addrspace()
> 
> I think, the patch is OK. I already tried to commit it to svn, but 
> unfortunately svn seems to be down again. But in my opinion the patch 
> should be integrated. Maybe there are some more problems like this; it 
> would be worth to check all that kind of functions if they are used 
> correctly or if *_irqsave should be used.

Try now.

-- 
Debian     - http://www.debian.org/
Linux 1394 - http://www.linux1394.org/
Subversion - http://subversion.tigris.org/
Deqo       - http://www.deqo.com/



