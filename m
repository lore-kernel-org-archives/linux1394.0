From: Ben Collins <bcollins@debian.org>
Subject: Re: [patch] linux-2.4 ieee1394_types.h compile error
Message-ID: <20030424224320.GA740@phunnypharm.org>
References: <200304242233.h3OMXabW002340@hirsch.in-berlin.de>
Mime-Version: 1.0
In-Reply-To: <200304242233.h3OMXabW002340@hirsch.in-berlin.de>
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Thu Apr 24 15:59:12 2003
Content-Type: text/plain; charset=us-ascii
Content-Transfer-Encoding: 8bit
Content-Disposition: inline
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Stefan Richter <stefanr@s5r6.in-berlin.de>
Cc: linux1394-devel@lists.sourceforge.net

On Fri, Apr 25, 2003 at 12:34:04AM +0200, Stefan Richter wrote:
> DECLARE_BITMAP() is not defined in most 2.4 kernels.

s/most/unrecent ones/

You are going to need recent 2.4.x kernels to compile ieee1394. I'm not
applying the patch on the basis that we don't need the backwards
compability.

-- 
Debian     - http://www.debian.org/
Linux 1394 - http://www.linux1394.org/
Subversion - http://subversion.tigris.org/
Deqo       - http://www.deqo.com/



