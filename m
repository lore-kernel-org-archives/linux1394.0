From: Ben Collins <bcollins@debian.org>
Subject: Re: CVS/Subversion - Python error
Message-ID: <20021212183602.GB504@hopper.phunnypharm.org>
References: <NDBBLGIKBJENLAMOLFHGGELMAEAB.mknecht@controlnet.com>
Mime-Version: 1.0
In-Reply-To: <NDBBLGIKBJENLAMOLFHGGELMAEAB.mknecht@controlnet.com>
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Thu Dec 12 10:38:03 2002
Content-Type: text/plain; charset=us-ascii
Content-Transfer-Encoding: 8bit
Content-Disposition: inline
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Mark Knecht <mknecht@controlnet.com>
Cc: Linux-1394-X-Dev <linux1394-devel@lists.sourceforge.net>, Linux-1394-Users <linux1394-user@lists.sourceforge.net>

On Thu, Dec 12, 2002 at 10:24:59AM -0800, Mark Knecht wrote:
> Hi,
>    I have not downloaded 1394 code in a while and tried to do it this
> morning at:
> 
> http://svn.linux1394.org/
> 
>    Clicking on the xml or viewcvs links produces a Python error.

Uh, no, xml view has nothing to do with python and it works fine.

Viewcvs is broken at the moment.

>    Is there a set of CVS commands that can be run from a terminal with this
> setup? I'm not that strong in CVS and just want to do the typical 
> 
> cvs login
> cvs -z3 up -Pd 

Nope, because this isn't CVS, it is SVN. Read the SVN page on
www.linux1394.org on how to get the repo via SVN. It's as simple (if not
simpler) and there are pre-compiled binaries available.

-- 
Debian     - http://www.debian.org/
Linux 1394 - http://www.linux1394.org/
Subversion - http://subversion.tigris.org/
Deqo       - http://www.deqo.com/



