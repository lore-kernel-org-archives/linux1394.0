From: Ben Collins <bcollins@debian.org>
Subject: Re: list corruption in hpsb_packet_sent()
Message-ID: <20040314204218.GA6311@phunnypharm.org>
References: <20040308145240.6c61993d.akpm@osdl.org> <20040312233130.GA31228@suse.de> <20040314185456.GA17554@suse.de>
Mime-Version: 1.0
In-Reply-To: <20040314185456.GA17554@suse.de>
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Sun Mar 14 14:12:43 2004
Content-Type: text/plain; charset=us-ascii
Content-Transfer-Encoding: 8bit
Content-Disposition: inline
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Olaf Hering <olh@suse.de>
Cc: linux1394-devel@lists.sourceforge.net

> I just got that again on the ibook while updating the gcc cvs tree, 2.6.4, revision 1184.

Try the latest svn revision (r1190). I've switched to using sk_buff_head
for the queue's, let's see if that helped.

-- 
Debian     - http://www.debian.org/
Linux 1394 - http://www.linux1394.org/
Subversion - http://subversion.tigris.org/
WatchGuard - http://www.watchguard.com/



