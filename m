From: Ben Collins <bcollins@debian.org>
Subject: Re: csr1212 integration
Message-ID: <20030703124750.GV501@phunnypharm.org>
References: <1057195454.9714.8065.camel@stevek>
Mime-Version: 1.0
In-Reply-To: <1057195454.9714.8065.camel@stevek>
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Thu Jul  3 07:08:15 2003
Content-Type: text/plain; charset=us-ascii
Content-Transfer-Encoding: 8bit
Content-Disposition: inline
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Steve Kinneberg <kinnebergsteve@acmsystems.com>
Cc: Linux1394dev <linux1394-devel@lists.sourceforge.net>

> The easiest solution is to make allocation of the 1394 space to be on a
> per host basis.  The downside to that solution is that all the highlevel
> drivers will then need to allocate their address spaces during
> add_host() for each host rather than once for all hosts at module
> install.

This is acceptable to me. Give me the weekend, and I'll have the change
ready for you.

-- 
Debian     - http://www.debian.org/
Linux 1394 - http://www.linux1394.org/
Subversion - http://subversion.tigris.org/
Deqo       - http://www.deqo.com/



