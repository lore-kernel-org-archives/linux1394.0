From: Ben Collins <bcollins@debian.org>
Subject: Re: Datatransfer with SBP2 dieing
Message-ID: <20040605140319.GB7515@phunnypharm.org>
References: <200406050827.i558RApn020816@einhorn.in-berlin.de> <1086444994.2974.3.camel@defiant>
Mime-Version: 1.0
In-Reply-To: <1086444994.2974.3.camel@defiant>
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Sat Jun  5 07:48:02 2004
Content-Type: text/plain; charset=us-ascii
Content-Transfer-Encoding: 8bit
Content-Disposition: inline
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Matthias Bl?sing <mblaesing@gmx.de>
Cc: linux1394-devel@lists.sourceforge.net

> Jun  5 16:09:32 defiant kernel: ohci1394: fw-host0: Unexpected tcode
> 0xf(0x0098fbff) in AR ctx=0, length=-1: dma prg stopped
> ====

This is interesting. A negative length, bad packet header. Looks like a
corrupted packet somehow.

-- 
Debian     - http://www.debian.org/
Linux 1394 - http://www.linux1394.org/
Subversion - http://subversion.tigris.org/
WatchGuard - http://www.watchguard.com/



