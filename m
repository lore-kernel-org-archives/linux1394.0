From: Ben Collins <bcollins@debian.org>
Subject: Re: OXFW 911 Dual IDE problem
Message-ID: <20040828133148.GB31541@phunnypharm.org>
References: <200408210837.i7L8bP5u019070@einhorn.in-berlin.de> <1093092764.7775.10.camel@localhost> <1093115156.7714.69.camel@localhost> <1093117594.7715.111.camel@localhost> <1093119176.7715.152.camel@localhost> <1093474942.10287.5.camel@localhost> <1093659871.2704.28.camel@dell> <1093712987.7616.18.camel@localhost>
Mime-Version: 1.0
In-Reply-To: <1093712987.7616.18.camel@localhost>
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Sat Aug 28 08:21:00 2004
Content-Type: text/plain; charset=us-ascii
Content-Transfer-Encoding: 8bit
Content-Disposition: inline
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Patric <pakar@imperialnet.org>
Cc: linux1394-devel@lists.sourceforge.net

> I agree that the SBP-2 driver should take care of the directory and
> handle everything in it, and i also think that this is what is supposed
> to happend (correct me if i'm wrong?).
>
> What i have been doing is debugging the code and see where it
> "missbehaves" and then comparing the code with the sbp2 driver from the
> 2.6.2 kernel. And what i have been seeing is that the sbp2 driver is the
> one that failes to parse and detect the drives.

There are two types of LUN support:

1) Seperate distinct unit-directories in a single node.

2) A single unit directory, with one or more LUN descriptions in it.

The second is the more complex of the two for sbp2 to handle. The
callbacks get a little recursive, and that's where the problem is likely
occuring. Check the probe callback, and see how it is getting handled for
LUN UD's.

-- 
Debian     - http://www.debian.org/
Linux 1394 - http://www.linux1394.org/
Subversion - http://subversion.tigris.org/
WatchGuard - http://www.watchguard.com/



