Message-ID: <3E8B3711.3070506@ict.tuwien.ac.at>
From: Manfred Weihs <weihs@ict.tuwien.ac.at>
MIME-Version: 1.0
Subject: Re: BUG in hilevel
References: <20030401120122.254c7f97.unrau@papillon.ru>
In-Reply-To: <20030401120122.254c7f97.unrau@papillon.ru>
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Wed Apr  2 11:23:20 2003
Content-Type: text/plain; charset=us-ascii; format=flowed
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: linux1394-devel@lists.sourceforge.net

Unrau Alexander wrote:
> Im tried close my libraw-based application at time
> exchanging it with device over libraw ARM-interface.
> On this, system crashed!
> 
> After long time debuging im find bug in hilevel.c
> 
> In functions
> hpsb_register_addrspace() and hpsb_unregister_addrspace()
> 
> lines:
>      write_lock_irq(&addr_space_lock);
>      write_unlock_irq(&addr_space_lock);
> need change to
>      write_unlock_irqrestore(&addr_space_lock, flags);
>      write_lock_irqsave(&addr_space_lock, flags);
> because interrupts may be already disabled.
> In particular functions
>      raw1394.c:arm_register()
>      raw1394.c:arm_unregister()
>      raw1394.c:raw1394_release()
> disable interrupt and call hpsb_register_addrspace() or
> hpsb_unregister_addrspace()

I think, the patch is OK. I already tried to commit it to svn, but 
unfortunately svn seems to be down again. But in my opinion the patch 
should be integrated. Maybe there are some more problems like this; it 
would be worth to check all that kind of functions if they are used 
correctly or if *_irqsave should be used.

Manfred





