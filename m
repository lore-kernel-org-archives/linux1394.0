From: Ben Collins <bcollins@debian.org>
Subject: Re: Doubts over IEEE1394 Node addressing Mechanism
Message-ID: <20040622142456.GB32620@phunnypharm.org>
References: <20040622134203.17152.qmail@web20108.mail.yahoo.com>
Mime-Version: 1.0
In-Reply-To: <20040622134203.17152.qmail@web20108.mail.yahoo.com>
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Tue Jun 22 07:54:28 2004
Content-Type: text/plain; charset=us-ascii
Content-Transfer-Encoding: 8bit
Content-Disposition: inline
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Jayateerth Fouzdar <fjayateerth@yahoo.com>
Cc: linux1394-devel@lists.sourceforge.net

On Tue, Jun 22, 2004 at 06:42:03AM -0700, Jayateerth Fouzdar wrote:
> Hi,
> 
> In IEEE1394 bus, each node has addressable space of 16
> Tera Bytes (48 bits offset). But my IEEE1394 host PCI
> card adapter card has only 4KB of buffer for each
> Asynchronous and Isochronous Transactions. When I read
> or write at locations greater than this address where
> the operations will be performed.
> If I want to read/write from another node greater than
> the address given above, how IEEE1394 bus will handle
> it or how should I take care of it in software?
> 
> I would be very thankful if some one can help me on
> above issues.

Not sure what you mean. The buffer is just to take in packets, and
doesn't have anything to do with addressable space. Each packet can be
as large as 4kb.

-- 
Debian     - http://www.debian.org/
Linux 1394 - http://www.linux1394.org/
Subversion - http://subversion.tigris.org/
WatchGuard - http://www.watchguard.com/



