From: Ben Collins <bcollins@debian.org>
Subject: Re: sbp2util_allocate_write_request_packet errors in 2.4.20pre11
Message-ID: <20021102153036.GQ1521@phunnypharm.org>
References: <20021101192911.A24592@suse.de> <20021101203239.GK1521@phunnypharm.org> <20021102151422.A27697@suse.de>
Mime-Version: 1.0
In-Reply-To: <20021102151422.A27697@suse.de>
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Sat Nov  2 07:36:01 2002
Content-Type: text/plain; charset=us-ascii
Content-Transfer-Encoding: 8bit
Content-Disposition: inline
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Olaf Hering <olh@suse.de>
Cc: linux1394-devel@lists.sourceforge.net

> This happend after a fresh boot, while extracting the
> linux-2.4.19.tar.bz2 on the FW drive. The ibook has 640mb ram, so
> everything should fit in the cache, maybe a read failure?

Try some of the sbp2 load options, see if they work around known
hardware issues (try sbp2_max_speed=1, aswell as the inquiry hack).

-- 
Debian     - http://www.debian.org/
Linux 1394 - http://www.linux1394.org/
Subversion - http://subversion.tigris.org/
Deqo       - http://www.deqo.com/



