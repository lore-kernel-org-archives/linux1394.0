From: Ben Collins <bcollins@debian.org>
Subject: Re: [SVN-Commits] rev 941 - trunk branches/linux-2.4
Message-ID: <20030528233449.GW4123@phunnypharm.org>
References: <E19L9Xz-0006jm-00@bristol.phunnypharm.org> <20030528223516.GU4123@phunnypharm.org> <1054164750.1229.87.camel@stevek> <20030528224459.GV4123@phunnypharm.org> <1054166192.1229.126.camel@stevek>
Mime-Version: 1.0
In-Reply-To: <1054166192.1229.126.camel@stevek>
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Wed May 28 17:40:05 2003
Content-Type: text/plain; charset=us-ascii
Content-Transfer-Encoding: 8bit
Content-Disposition: inline
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Steve Kinneberg <kinnebergsteve@acmsystems.com>
Cc: linux1394-devel@lists.sourceforge.net

> If sbp2.c needs values for its max_rec that are just one off from what
> the 1394 spec defines, wouldn't it make more sense from a maintenance
> standpoint to use a single table and various drivers compute their own
> values from that table?

You're assuming that there's a one-to-one translation. There may not be.
So for now, I would use seperate table just for sbp2. I've not seen
anything in the rest of the code that needs anything like this.



-- 
Debian     - http://www.debian.org/
Linux 1394 - http://www.linux1394.org/
Subversion - http://subversion.tigris.org/
Deqo       - http://www.deqo.com/



