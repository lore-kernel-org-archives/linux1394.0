From: Ben Collins <bcollins@debian.org>
Subject: Re: /dev/raw1394 documentation
Message-ID: <20031210214722.GD586@phunnypharm.org>
References: <3FD4DAF6.7010809@gmx.de> <20031208221950.GN586@phunnypharm.org> <3FD78FFF.9070200@gmx.de>
Mime-Version: 1.0
In-Reply-To: <3FD78FFF.9070200@gmx.de>
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Wed Dec 10 14:06:01 2003
Content-Type: text/plain; charset=us-ascii
Content-Transfer-Encoding: 8bit
Content-Disposition: inline
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Matthias Wenzel <maZZoo@gmx.de>
Cc: linux1394-devel@lists.sourceforge.net

On Wed, Dec 10, 2003 at 10:28:31PM +0100, Matthias Wenzel wrote:
> Ben Collins wrote:
> >On Mon, Dec 08, 2003 at 09:11:34PM +0100, Matthias Wenzel wrote:
> >
> >>Is there any furter documentation on handling /dev/raw1394 ? And yes I 
> >>mean /dev/raw1394, not libraw1394.
> >>Is there some example code (besides libraw1394) that uses /dev/raw1394 ?
> >>Explanations of ioctls or alike?
> >
> >There are docs on linux1394.org, and as always there's the raw1394
> >driver itself.
> 
> I couldn't find any /dev/raw1394 docs on linux1394.org - always willing 
> to provide some docs once I'm there. Did I not look close enough?

There are only libraw1394 docs. If you need docs on the raw1394 device,
use the code. It's not meant to be accessed directly, thus the whole
point of libraw1394.

> libraw1394 doesn't call any ioctl() !? All I can see is R/W of struct 
> raw1394_request .
> Who ever handled the ioctl in /usr/src/linux/drivers/ieee1394/raw1394.c ?
> What's the use of those?
> 
> Using 2.6.X BTW.

It uses read/write and ioctl's. The only ioctl's I see it using are
related to ISO in src/iso.c.

-- 
Debian     - http://www.debian.org/
Linux 1394 - http://www.linux1394.org/
Subversion - http://subversion.tigris.org/
WatchGuard - http://www.watchguard.com/



