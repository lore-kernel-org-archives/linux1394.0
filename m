From: Ben Collins <bcollins@debian.org>
Subject: Re: clean up on crash broken
Message-ID: <20030415194006.GF16706@phunnypharm.org>
References: <200304151031.29711.Daniel.A.Christian@NASA.gov> <20030415175321.GD16706@phunnypharm.org> <200304151230.14002.Daniel.A.Christian@NASA.gov>
Mime-Version: 1.0
In-Reply-To: <200304151230.14002.Daniel.A.Christian@NASA.gov>
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Tue Apr 15 12:47:03 2003
Content-Type: text/plain; charset=us-ascii
Content-Transfer-Encoding: 8bit
Content-Disposition: inline
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Dan Christian <Daniel.A.Christian@NASA.gov>
Cc: linux1394-devel@lists.sourceforge.net

> The dmesg log from unloading the drivers looks like this:
> video1394: Removed video1394 module
> ieee1394: NodeMgr: Exiting thread for <NULL>
> ieee1394: Device removed: Node[00:1023]  GUID[00d0f540030004c9]  
> [Unknown]
> Unable to handle kernel paging request at virtual address f89c48cc
>  printing eip:
> f89a8cfc
> *pde = 019d6067
> *pte = 00000000
> Oops: 0000
> CPU:    0
> EIP:    0010:[<f89a8cfc>]    Not tainted
> ...
> 
> So, it's not a actually problem of cleaning up after a failed 
> application.

Yeah, that's what I figured, which was why I suggested the kernel logs.
You need to run this crash through ksymoops so we can see the traceback
where it is occuring.

-- 
Debian     - http://www.debian.org/
Linux 1394 - http://www.linux1394.org/
Subversion - http://subversion.tigris.org/
Deqo       - http://www.deqo.com/



