From: Ben Collins <bcollins@debian.org>
Subject: Re: [patch] linux-2.4 ieee1394_types.h compile error
Message-ID: <20030425015244.GA870@phunnypharm.org>
References: <20030424224320.GA740@phunnypharm.org> <200304250151.h3P1p2bW024650@hirsch.in-berlin.de>
Mime-Version: 1.0
In-Reply-To: <200304250151.h3P1p2bW024650@hirsch.in-berlin.de>
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Thu Apr 24 19:09:08 2003
Content-Type: text/plain; charset=us-ascii
Content-Transfer-Encoding: 8bit
Content-Disposition: inline
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Stefan Richter <stefanr@s5r6.in-berlin.de>
Cc: linux1394-devel@lists.sourceforge.net

On Fri, Apr 25, 2003 at 03:51:30AM +0200, Stefan Richter wrote:
> On 24 Apr, Ben Collins wrote:
> >> DECLARE_BITMAP() is not defined in most 2.4 kernels.
> 
> And so is CLEAR_BITMAP() which I forgot in the previous patch.
> Correction attached.

Tell you what, go back to defining the macros as a backup, and not
removing our usage of them, and I'll add the patch.

-- 
Debian     - http://www.debian.org/
Linux 1394 - http://www.linux1394.org/
Subversion - http://subversion.tigris.org/
Deqo       - http://www.deqo.com/



