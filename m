From: Ben Collins <bcollins@debian.org>
Subject: Re: eth1394 changes in SVN 954
Message-ID: <20030616133340.GR542@hopper.phunnypharm.org>
References: <1055736966.1878.39.camel@dell>
Mime-Version: 1.0
In-Reply-To: <1055736966.1878.39.camel@dell>
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Mon Jun 16 07:40:27 2003
Content-Type: text/plain; charset=us-ascii
Content-Transfer-Encoding: 8bit
Content-Disposition: inline
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Steve Kinneberg <kberg@pobox.com>
Cc: Linux1394 Devel <linux1394-devel@lists.sourceforge.net>

On Sun, Jun 15, 2003 at 09:16:06PM -0700, Steve Kinneberg wrote:
> Ben,
> I put the skb_linearize() call into eth1394 because of data corruption
> and occasional kernel panics when transferring data with http and ftp. 
> I realize that it's not the ideal solution performance wise, but it is
> the quickest solution to put in place to make eth1394 usable.  eth1394
> does not deal with non-linear skb's.  If you or anyone else have
> alternate solutions, I am open to suggestions.  (I certainly don't know
> all there is to know about Linux's IP stack, so hints and suggestions
> are always welcome.)
> 
> The approach that I'm trying to take with eth1394 is to get it working
> correctly with respect to RFC 2734 and stability.  I'm not ignoring
> performance, I'm just not giving it the same priority as the RFC and
> stability.
> 
> I'll probably put the skb_linearize() back in until a better solution
> presents itself (this time with a comment as to its existence in the
> code).

No, don't. The reason you had to call skb_linearize() was because
NET_IF_SG was put in the ethernet flags...SG meaning scatter-gather.
Removing that flag means skb_linearize() doesn't have to be called.

I removed the NET_IF_SG, and also removed skb_linearize(). This was
pointed out to me by David Miller, who certainly knows all there is to
know about the Linux ethernet and network subsystems.

-- 
Debian     - http://www.debian.org/
Linux 1394 - http://www.linux1394.org/
Subversion - http://subversion.tigris.org/
Deqo       - http://www.deqo.com/



