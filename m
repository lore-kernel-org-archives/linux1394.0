From: Ben Collins <bcollins@debian.org>
Subject: Re: [PATCH] Fix sleeping while holding rwlock in highlevel.c
Message-ID: <20040423135341.GR3647@phunnypharm.org>
References: <408733E4.8000403@exavio.com.cn> <20040423040550.GQ3647@phunnypharm.org> <4088A9BB.3010901@exavio.com.cn>
Mime-Version: 1.0
In-Reply-To: <4088A9BB.3010901@exavio.com.cn>
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Fri Apr 23 07:27:24 2004
Content-Type: text/plain; charset=us-ascii
Content-Transfer-Encoding: 8bit
Content-Disposition: inline
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Yao Peter <peter@exavio.com.cn>
Cc: linux1394-devel@lists.sourceforge.net

On Fri, Apr 23, 2004 at 01:29:31PM +0800, Yao Peter wrote:
> Let me explain a bit. I use a rwlock and a semaphore together to protect 
> the list, because we have to use the list both in process context and 
> irq context. When we are just travelling on the list in process context 
> which can sleep, we grab the semaphore to go; when we want to add/remove 
> entries to/from the list in process context, we have to grab both the 
> semaphore and writelock; when we are travelling the list in irq context 
> which can't sleep, we only grab the readlock. We don't have to grab the 
> readlock when travelling in process context because in this case we 
> never modify the list in irq. That's the reason why I removed the 
> read_lock()'s in the codes you quoted. It will be ok to also grab the 
> readlock after down() the semaphore, but it is unnecessary.
> Does this make sense?

It's a very fragile thing to have to different kinds of locks for the
same data and use one, the other or both in different contexts.

-- 
Debian     - http://www.debian.org/
Linux 1394 - http://www.linux1394.org/
Subversion - http://subversion.tigris.org/
WatchGuard - http://www.watchguard.com/



