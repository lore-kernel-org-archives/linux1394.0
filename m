From: Ben Collins <bcollins@debian.org>
Subject: Re: RFC, patch: ignore "inactive" link
Message-ID: <20021027011700.GD1521@phunnypharm.org>
References: <200210270106.g9R168vZ032157@hirsch.in-berlin.de>
Mime-Version: 1.0
In-Reply-To: <200210270106.g9R168vZ032157@hirsch.in-berlin.de>
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Sat Oct 26 18:18:01 2002
Content-Type: text/plain; charset=us-ascii
Content-Transfer-Encoding: 8bit
Content-Disposition: inline
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Stefan Richter <stefanr@s5r6.in-berlin.de>
Cc: linux1394-devel@lists.sourceforge.net

On Sun, Oct 27, 2002 at 02:09:07AM +0100, Stefan Richter wrote:
> On 27 Oct, I wrote:
> > Should the added MODULE_PARM go into nodemgr.c?
> I shifted it from ieee1394_core.c to nodemgr.c after spotting
> another MODULE_PARM in csr.c.

Good, becuase your previous patch would not have worked at all :)


-- 
Debian     - http://www.debian.org/
Linux 1394 - http://www.linux1394.org/
Subversion - http://subversion.tigris.org/
Deqo       - http://www.deqo.com/



