From: Ben Collins <bcollins@debian.org>
Subject: Re: Some VIA based OHCI adapters return bogus max_packet
Message-ID: <20040224193622.GL468@phunnypharm.org>
References: <200402241934.i1OJYho5009853@einhorn.in-berlin.de>
Mime-Version: 1.0
In-Reply-To: <200402241934.i1OJYho5009853@einhorn.in-berlin.de>
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Tue Feb 24 12:06:08 2004
Content-Type: text/plain; charset=us-ascii
Content-Transfer-Encoding: 8bit
Content-Disposition: inline
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Stefan Richter <stefanr@s5r6.in-berlin.de>
Cc: linux1394-devel@lists.sourceforge.net

>  2. checks for other characteristic features of the affected
>     adapters, e.g. OHCI version 1.0 or even a manufacturer ID(?),
>  3. logs a warning, and finally
>  4. overrides max_packet with 2048?

There are already VENDOR checks in ohci_initialize. Add another one for
this card.

-- 
Debian     - http://www.debian.org/
Linux 1394 - http://www.linux1394.org/
Subversion - http://subversion.tigris.org/
WatchGuard - http://www.watchguard.com/



