From: Ben Collins <bcollins@debian.org>
Subject: Re: [minor nit] SBP-2 from multiple cards on the same bus
Message-ID: <20030619161840.GF542@hopper.phunnypharm.org>
References: <20030619130957.A32378@morpheus>
Mime-Version: 1.0
In-Reply-To: <20030619130957.A32378@morpheus>
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Thu Jun 19 10:28:16 2003
Content-Type: text/plain; charset=us-ascii
Content-Transfer-Encoding: 8bit
Content-Disposition: inline
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Dan Maas <dmaas@maasdigital.com>
Cc: linux1394-devel@lists.sourceforge.net

> This is not a serious problem for me. I can always remove the loopback
> when I need to access a sbp2 disk. I was just wondering if there might
> be an easy way to fix this behavior, or if it's too difficult to
> bother with.

IMO, this is inherent in the nodemgr stack.

Maybe the nodes should check the EUI's and make sure we aren't creating
(and scanning!) the same node more than once. We would need a host ref
count per node to know when it isn't referenced anymore and this
requires removing.

That would keep SBP-2 from getting the same node twice for probing.

-- 
Debian     - http://www.debian.org/
Linux 1394 - http://www.linux1394.org/
Subversion - http://subversion.tigris.org/
Deqo       - http://www.deqo.com/



