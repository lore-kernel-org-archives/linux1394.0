From: Ben Collins <bcollins@debian.org>
Subject: Re: [BUG] [PATCH 2.4] ieee1394 locking bug in nodemgr
Message-ID: <20030924165559.GH718@phunnypharm.org>
References: <20030924164832.GB26237@master.mivlgu.local>
Mime-Version: 1.0
In-Reply-To: <20030924164832.GB26237@master.mivlgu.local>
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Wed Sep 24 10:21:12 2003
Content-Type: text/plain; charset=us-ascii
Content-Transfer-Encoding: 8bit
Content-Disposition: inline
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Sergey Vlasov <vsu@altlinux.ru>
Cc: linux1394-devel@lists.sourceforge.net, linux-kernel@vger.kernel.org

On Wed, Sep 24, 2003 at 08:48:32PM +0400, Sergey Vlasov wrote:
> Hello!
> 
> I have found a locking bug in ieee1394 nodemgr_host_thread() (in
> Linux 2.4.22; checked at linux.bkbits.net - the code in question did
> not change).

Good catch. Patch applied to all branches.


-- 
Debian     - http://www.debian.org/
Linux 1394 - http://www.linux1394.org/
Subversion - http://subversion.tigris.org/
WatchGuard - http://www.watchguard.com/



