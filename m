From: Ben Collins <bcollins@debian.org>
Subject: Re: RFC: patch to change sbp2's default scsi behavior
Message-ID: <20021021173157.GE536@phunnypharm.org>
References: <E183ULF-0006Jv-00@usw-sf-list2.sourceforge.net> <OLEAJILPACPICKCLJJHCEELFDEAA.jamesg@filanet.com>
Mime-Version: 1.0
In-Reply-To: <OLEAJILPACPICKCLJJHCEELFDEAA.jamesg@filanet.com>
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Mon Oct 21 10:33:02 2002
Content-Type: text/plain; charset=us-ascii
Content-Transfer-Encoding: 8bit
Content-Disposition: inline
List-Id: <linux1394-devel.lists.sourceforge.net>
To: James Goodwin <jamesg@filanet.com>
Cc: linux1394-devel@lists.sourceforge.net

> 2) I've also run into one really badly behaved sbp2 device which would not
> operate reliably if there even sbp2 operations on-going to other nodes
> (quite bizarre). So, I added the serialize_io load option for this case, and
> to aid in any debugging of the sbp2 driver (SMP issues, etc.). We might want
> to consider keeping this load option (for debugging purposes).

Ok. How about I leave the the serialize_io option. Both problem cases
you mention will likely show up the same way, so perhaps we should have
one way to fix them.

Was there ever a way to determine the firmware reliably for these
devices?

-- 
Debian     - http://www.debian.org/
Linux 1394 - http://www.linux1394.org/
Subversion - http://subversion.tigris.org/
Deqo       - http://www.deqo.com/



