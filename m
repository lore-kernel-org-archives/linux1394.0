Subject: eth1394 changes in SVN 954
From: Steve Kinneberg <kberg@pobox.com>
Message-Id: <1055736966.1878.39.camel@dell>
Mime-Version: 1.0
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Sun Jun 15 21:21:02 2003
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Ben Collins <bcollins@debian.org>
Cc: Linux1394 Devel <linux1394-devel@lists.sourceforge.net>

Ben,
I put the skb_linearize() call into eth1394 because of data corruption
and occasional kernel panics when transferring data with http and ftp. 
I realize that it's not the ideal solution performance wise, but it is
the quickest solution to put in place to make eth1394 usable.  eth1394
does not deal with non-linear skb's.  If you or anyone else have
alternate solutions, I am open to suggestions.  (I certainly don't know
all there is to know about Linux's IP stack, so hints and suggestions
are always welcome.)

The approach that I'm trying to take with eth1394 is to get it working
correctly with respect to RFC 2734 and stability.  I'm not ignoring
performance, I'm just not giving it the same priority as the RFC and
stability.

I'll probably put the skb_linearize() back in until a better solution
presents itself (this time with a comment as to its existence in the
code).

Steve Kinneberg




