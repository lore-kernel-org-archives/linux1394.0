From: Ben Collins <bcollins@debian.org>
Subject: Re: khpsbpkt: kfree_skb passed an skb still on a list
Message-ID: <20040405160642.GF13168@phunnypharm.org>
References: <orn066kygo.fsf@livre.redhat.lsd.ic.unicamp.br> <or65cglxpy.fsf@livre.redhat.lsd.ic.unicamp.br> <or7jwwl0ai.fsf@livre.redhat.lsd.ic.unicamp.br> <200404042311.47168.dtor_core@ameritech.net>
Mime-Version: 1.0
In-Reply-To: <200404042311.47168.dtor_core@ameritech.net>
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Mon Apr  5 09:20:04 2004
Content-Type: text/plain; charset=us-ascii
Content-Transfer-Encoding: 8bit
Content-Disposition: inline
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Dmitry Torokhov <dtor_core@ameritech.net>
Cc: Alexandre Oliva <oliva@lsd.ic.unicamp.br>, linux1394-devel@lists.sourceforge.net

> I think you are now seeing some other problem. I was getting the aborted
> messages from spb2 before, the difference is that with my fix the system
> recovers fine (but since you are using RAID it can change thigs wrt
> recovery).
> 
> Btw, I have better version of my patch as the first attempt could cause
> memory leakage. It will give you some fuzz as it is on top of my trailing
> whitespace fixes that you can fetch from:
> 
> http://www.geocities.com/dt_or/ieee1394/ieee1394-whitespace.tar.gz

I don't like the way this patch is done. I understand what it is doing,
but it just looks like adding yet another atomic to patch over a bigger
issue.

We need to make this logic much easier to follow and much less prone to
errors.

I think you could replace the completion_armed thing with just a
spinlock on hpsbpkt_queue.lock and check if the skb is already on that
list.

-- 
Debian     - http://www.debian.org/
Linux 1394 - http://www.linux1394.org/
Subversion - http://subversion.tigris.org/
WatchGuard - http://www.watchguard.com/



