From: Ben Collins <bcollins@debian.org>
Subject: Re: Firewire
Message-ID: <20030725134755.GC1512@phunnypharm.org>
References: <20030724223615.GN1512@phunnypharm.org> <20030724230928.GB23196@ruvolo.net> <1059095616.1897.34.camel@torrey.et.myrio.com> <20030725012723.GF23196@ruvolo.net> <20030725012908.GT1512@phunnypharm.org> <1059103424.24427.108.camel@daedalus.samhome.net> <20030725041234.GX1512@phunnypharm.org> <20030725053920.GH23196@ruvolo.net> <20030725133438.GZ1512@phunnypharm.org> <3F213961.3090501@rogers.com>
Mime-Version: 1.0
In-Reply-To: <3F213961.3090501@rogers.com>
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Fri Jul 25 07:00:16 2003
Content-Type: text/plain; charset=us-ascii
Content-Transfer-Encoding: 8bit
Content-Disposition: inline
List-Id: <linux1394-devel.lists.sourceforge.net>
To: gaxt <gaxt@rogers.com>
Cc: Linux Kernel <linux-kernel@vger.kernel.org>, linux firewire devel <linux1394-devel@lists.sourceforge.net>

> root@localhost linux # cat firewire2 | patch -p1
> missing header for unified diff at line 5 of patch
> can't find file to patch at input line 5
> Perhaps you used the wrong -p or --strip option?
> The text leading up to this was:
> --------------------------
> |Index: ieee1394_core.c
> |===================================================================
> |--- ieee1394_core.c    (revision 1013)
> |+++ ieee1394_core.c    (working copy)
> --------------------------
> File to patch:
> root@localhost linux #

My mistake for not doing a full path diff. Do this:

patch drivers/ieee1394/ieee1394_core.c < firewire2

> Also, how do I compiled the modules with debug enabled? Thanks.

There's a config option under IEEE1394 for verbose debugging.

-- 
Debian     - http://www.debian.org/
Linux 1394 - http://www.linux1394.org/
Subversion - http://subversion.tigris.org/



