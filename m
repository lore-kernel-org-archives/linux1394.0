From: Ben Collins <bcollins@debian.org>
Subject: Re: librom1394/libavc1394 for targets
Message-ID: <20021014200833.GB1084@phunnypharm.org>
References: <20021014193526.C434642C6B@smtp-relay.omnis.com>
Mime-Version: 1.0
In-Reply-To: <20021014193526.C434642C6B@smtp-relay.omnis.com>
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Mon Oct 14 13:09:03 2002
Content-Type: text/plain; charset=us-ascii
Content-Transfer-Encoding: 8bit
Content-Disposition: inline
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Alan Perry <alanp@snowmoose.com>
Cc: linux1394-devel@lists.sourceforge.net

> One big problem that I see is the lack of a common config ROM interface
> used across the Linux 1394 work.  How do I implement a device that
> implements both, say, SBP and AV/C, but keep the modules separate. 
> IIRC, the current SBP modules presumes it is the only thing that needs
> config tom entries.  A common config ROM module is probably needed
> (which I could do, but don't really want to).

Look at the new code checked in recently that allows for dynamic config
rom of the host.

It's a little rough, but it works.

-- 
Debian     - http://www.debian.org/
Linux 1394 - http://www.linux1394.org/
Subversion - http://subversion.tigris.org/
Deqo       - http://www.deqo.com/



