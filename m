From: Ben Collins <bcollins@debian.org>
Subject: Re: [Linux1394-cvslog] rev 810 - branches/linux-2.4
Message-ID: <20030301021410.GN2896@phunnypharm.org>
References: <E18ow65-0003Ua-00@zachery.phunnypharm.org>
Mime-Version: 1.0
In-Reply-To: <E18ow65-0003Ua-00@zachery.phunnypharm.org>
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Fri Feb 28 18:16:10 2003
Content-Type: text/plain; charset=us-ascii
Content-Transfer-Encoding: 8bit
Content-Disposition: inline
List-Id: <linux1394-devel.lists.sourceforge.net>
To: linux1394-devel@lists.sourceforge.net

On Fri, Feb 28, 2003 at 08:47:29PM -0500, SVN User wrote:
> Author: dmaas
> Date: 2003-02-28 20:47:27 -0500 (Fri, 28 Feb 2003)
> New Revision: 810
> 
> Modified:
>    branches/linux-2.4/ieee1394.h
>    branches/linux-2.4/ohci1394.c
>    branches/linux-2.4/ohci1394.h
> Log:
> sync ohci1394 as much as possible with trunk

Are you sure this works? You merged over half of the GASP stuff that
was in ohci1394 without the rest of what's in the ieee1394 layer. I
don't see much of this merge that really is needed in 2.4.

-- 
Debian     - http://www.debian.org/
Linux 1394 - http://www.linux1394.org/
Subversion - http://subversion.tigris.org/
Deqo       - http://www.deqo.com/



