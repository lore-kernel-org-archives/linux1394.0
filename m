From: Ben Collins <bcollins@debian.org>
Subject: Re: nodemgr.c fix
Message-ID: <20030417215440.GJ2528@phunnypharm.org>
References: <1050615081.211.14.camel@firebird>
Mime-Version: 1.0
In-Reply-To: <1050615081.211.14.camel@firebird>
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Thu Apr 17 15:04:08 2003
Content-Type: text/plain; charset=us-ascii
Content-Transfer-Encoding: 8bit
Content-Disposition: inline
List-Id: <linux1394-devel.lists.sourceforge.net>
To: "Scott D. Weber" <sdw3@lehigh.edu>
Cc: linux1394-devel@lists.sourceforge.net

On Thu, Apr 17, 2003 at 05:31:20PM -0400, Scott D. Weber wrote:
> I hope I'm posting this in the proper place and that I'm not out of line
> doing so.  If I am, I apologize, and please ignore my email.

You sent it to the perfect place.

> I have located what I believe to be a small bug in nodemgr.c.  When
> reading the config rom into the unit directory quadlets array, the infop
> pointer is incremented incorrectly.

Nice catch. Patch applied to trunk and linux-2.4 branch.

-- 
Debian     - http://www.debian.org/
Linux 1394 - http://www.linux1394.org/
Subversion - http://subversion.tigris.org/
Deqo       - http://www.deqo.com/



