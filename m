From: Ben Collins <bcollins@debian.org>
Subject: Re: [SVN-Commits] rev 941 - trunk branches/linux-2.4
Message-ID: <20030529022057.GA4123@phunnypharm.org>
References: <E19L9Xz-0006jm-00@bristol.phunnypharm.org> <20030528223516.GU4123@phunnypharm.org> <1054164750.1229.87.camel@stevek> <20030528224459.GV4123@phunnypharm.org> <1054166192.1229.126.camel@stevek> <20030528233449.GW4123@phunnypharm.org> <1054170802.1230.223.camel@stevek> <20030529003930.GZ4123@phunnypharm.org> <1054176785.3572.105.camel@localhost.localdomain>
Mime-Version: 1.0
In-Reply-To: <1054176785.3572.105.camel@localhost.localdomain>
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Wed May 28 20:15:10 2003
Content-Type: text/plain; charset=us-ascii
Content-Transfer-Encoding: 8bit
Content-Disposition: inline
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Steve Kinneberg <kberg@pobox.com>
Cc: Steve Kinneberg <kinnebergsteve@acmsystems.com>, linux1394 <linux1394-devel@lists.sourceforge.net>

> in 1394a (the original 1394 spec didn't have a max_rec field and the max
> packet size was locked to the data speed).  In fact, I have been using
> an OHCI card that supports S400 speeds but can only handle 1024 byte
> packets (it's been quite handy in testing link fragmentation).

Same here. My old TI card handles S400, but only a max_rec of 1024, and
SBP-2 handles that fine.

-- 
Debian     - http://www.debian.org/
Linux 1394 - http://www.linux1394.org/
Subversion - http://subversion.tigris.org/
Deqo       - http://www.deqo.com/



