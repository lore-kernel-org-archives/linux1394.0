From: Ben Collins <bcollins@debian.org>
Subject: Re: 2.6.5-rc3-mm1
Message-ID: <20040331060524.GI13168@phunnypharm.org>
References: <1080710943.4050.7.camel@blaze.homeip.net> <20040330213715.678ec46f.akpm@osdl.org>
Mime-Version: 1.0
In-Reply-To: <20040330213715.678ec46f.akpm@osdl.org>
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Tue Mar 30 22:12:01 2004
Content-Type: text/plain; charset=us-ascii
Content-Transfer-Encoding: 8bit
Content-Disposition: inline
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Andrew Morton <akpm@osdl.org>
Cc: linux1394-devel@lists.sourceforge.net, Paul Blazejowski <paulb@blazebox.homeip.net>

> Guys, is there anything we can do about that mdelay-in-hard-IRQ, or should
> I just make this warning go away?

Can you make the warning only enabled with a kernel debug option? I can
take a look at the mdelay thing in the meantime though.

-- 
Debian     - http://www.debian.org/
Linux 1394 - http://www.linux1394.org/
Subversion - http://subversion.tigris.org/
WatchGuard - http://www.watchguard.com/



