From: Ben Collins <bcollins@debian.org>
Subject: Re: Patch for setting root reliably
Message-ID: <20021021213527.GR536@phunnypharm.org>
References: <20021021203438.GO536@phunnypharm.org> <000e01c27946$e50bc2a0$2b416b82@ai.sri.com>
Mime-Version: 1.0
In-Reply-To: <000e01c27946$e50bc2a0$2b416b82@ai.sri.com>
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Mon Oct 21 14:36:05 2002
Content-Type: text/plain; charset=us-ascii
Content-Transfer-Encoding: 8bit
Content-Disposition: inline
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Kurt Konolige <konolige@AI.SRI.COM>
Cc: linux1394-devel@lists.sourceforge.net

> About (2) below: I find it hard to believe that if I fix ohci1394.c, you
> can't add that fix because it won't fix something else.  I looked briefly at
> the pcilynx code, and I'm just not competent to say what should be done
> there.  Alternatively, if the handle_selfid() call can be moved past the bus
> interrupt reset in the ohci1394 code, that would fix things, too.  But
> again, I don't know enough about the whole system to know if this is ok.

Then you'll just have to live with the fact that your patch wont be
applied as-is. Which means something else will have to fix it up in a
suitable way (with all the discrepancies fixed) before it gets applied.

That's not my fault, so please don't take it out on us when your buggy
patch doesn't get applied.

-- 
Debian     - http://www.debian.org/
Linux 1394 - http://www.linux1394.org/
Subversion - http://subversion.tigris.org/
Deqo       - http://www.deqo.com/



