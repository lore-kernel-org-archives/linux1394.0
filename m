From: Unrau Alexander <unrau@papillon.ru>
Subject: Re: arm_register() problem with big memory areas
Message-Id: <20030526144417.4959a621.unrau@papillon.ru>
In-Reply-To: <11547.1053935112@www65.gmx.net>
References: <11547.1053935112@www65.gmx.net>
Mime-Version: 1.0
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Mon May 26 01:41:04 2003
Content-Type: text/plain; charset=US-ASCII
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: linux1394-devel@lists.sourceforge.net

Hi!
  
> The kmalloc() call fails. Unfortunately I'm no kernel hacker (at least until
> now), but the kmalloc man page 
> says something about a maximum size of 128k, so this seems to be the
> problem. 
> What has to be done to fix this problem ? 
> In my first stupid attempt I simply replaced the kmalloc() call with a
> vmalloc() call, then libraw1394 crashed. 
> Any help is very appreciated. 

I write PATH for it, see thread in this list of 8 Apr 2003

Subject: [PATCH] Raw1394 big ARM blocks, ioctl and mmap access to it.

But I did not have time to make the further changes according to remarks
of Dan Maas.
And I not absolutely with him agree concerning use of one big mmap block.


-- 
Unrau Alexander
Papillon Systems



