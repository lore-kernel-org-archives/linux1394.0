From: Ben Collins <bcollins@debian.org>
Subject: Re: Fw: [BUG][2.5.63] kernel BUG at mm/slab.c:1101
Message-ID: <20030226225129.GB3919@phunnypharm.org>
References: <20030226143803.181adb0d.akpm@digeo.com>
Mime-Version: 1.0
In-Reply-To: <20030226143803.181adb0d.akpm@digeo.com>
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Wed Feb 26 14:53:22 2003
Content-Type: text/plain; charset=us-ascii
Content-Transfer-Encoding: 8bit
Content-Disposition: inline
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Andrew Morton <akpm@digeo.com>
Cc: linux1394-devel@lists.sourceforge.net

On Wed, Feb 26, 2003 at 02:38:03PM -0800, Andrew Morton wrote:
> 
> This does appear to be a bug in the 1394 code.  hl_all_hosts() is calling 
> sbp2_add_host() with interrupts disabled, and under spinlock.  But the add_host
> command does tons of things which are illegal in that context. 

It's one of those things I've been meaning to address soon.

-- 
Debian     - http://www.debian.org/
Linux 1394 - http://www.linux1394.org/
Subversion - http://subversion.tigris.org/
Deqo       - http://www.deqo.com/



