From: Ben Collins <bcollins@debian.org>
Subject: Re: 2.6 sbp2 runs only at half speed
Message-ID: <20040426121226.GK3647@phunnypharm.org>
References: <20040426085920.GA26119@suse.de>
Mime-Version: 1.0
In-Reply-To: <20040426085920.GA26119@suse.de>
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Mon Apr 26 05:50:03 2004
Content-Type: text/plain; charset=us-ascii
Content-Transfer-Encoding: 8bit
Content-Disposition: inline
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Olaf Hering <olh@suse.de>
Cc: linux1394-devel@lists.sourceforge.net

> /dev/sda:
>  Timing buffer-cache reads:   800 MB in  2.01 seconds = 398.47 MB/sec
>  Timing buffered disk reads:   16 MB in  3.10 seconds =   5.17 MB/sec

I get this on sparc64 with 2.6.6-rc2:

 Timing buffer-cache reads:   544 MB in  2.00 seconds = 272.00 MB/sec
 Timing buffered disk reads:   60 MB in  3.06 seconds =  19.61 MB/sec


-- 
Debian     - http://www.debian.org/
Linux 1394 - http://www.linux1394.org/
Subversion - http://subversion.tigris.org/
WatchGuard - http://www.watchguard.com/



