From: Ben Collins <bcollins@debian.org>
Subject: Re: clean up on crash broken
Message-ID: <20030415175321.GD16706@phunnypharm.org>
References: <200304151031.29711.Daniel.A.Christian@NASA.gov>
Mime-Version: 1.0
In-Reply-To: <200304151031.29711.Daniel.A.Christian@NASA.gov>
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Tue Apr 15 11:01:01 2003
Content-Type: text/plain; charset=us-ascii
Content-Transfer-Encoding: 8bit
Content-Disposition: inline
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Dan Christian <Daniel.A.Christian@NASA.gov>
Cc: linux1394-devel@lists.sourceforge.net

On Tue, Apr 15, 2003 at 10:31:29AM -0700, Dan Christian wrote:
> I'm monitoring one of two cameras using coriander (using the video1394 
> driver).  After an application crash, I can't restart coriander 
> (VIDEO1394_LISTEN_CHANNEL ioctl failed!) and I can no longer remove the 
> video1394, ohci1394, or ieee139 kernel modules.  Unplugging all 1394 
> devices doesn't help.  The error I get is:

Did you get anything in the kernel logs?

-- 
Debian     - http://www.debian.org/
Linux 1394 - http://www.linux1394.org/
Subversion - http://subversion.tigris.org/
Deqo       - http://www.deqo.com/



