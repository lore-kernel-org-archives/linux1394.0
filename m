From: Ben Collins <bcollins@debian.org>
Subject: Re: shared drive from another node
Message-ID: <20030610131512.GM3282@phunnypharm.org>
References: <20030610113734.GA9053@suse.de> <20030610122920.GI3282@phunnypharm.org> <20030610140753.GB20936@suse.de>
Mime-Version: 1.0
In-Reply-To: <20030610140753.GB20936@suse.de>
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Tue Jun 10 07:13:08 2003
Content-Type: text/plain; charset=us-ascii
Content-Transfer-Encoding: 8bit
Content-Disposition: inline
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Olaf Hering <olh@suse.de>
Cc: linux1394-devel@lists.sourceforge.net

> Would that 'sbp2_exclusive_login=0' work ok for read-only access, is it
> only dangerous with write access?
> Who handles the sharing, harware or software?

I would only use it with filesystems that support such access. I
attempted it with ext2, and ext2 hit some assertions because of on-disk
structures changing out from underneath of in-memory things. This was
read-only still.

There are filesystems that support such sharing. Sharing has to be
handled by the filesystem. Neither the hardware, nor the SBP-2 driver
can know how the device is being used.

-- 
Debian     - http://www.debian.org/
Linux 1394 - http://www.linux1394.org/
Subversion - http://subversion.tigris.org/
Deqo       - http://www.deqo.com/



