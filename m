From: Ben Collins <bcollins@debian.org>
Subject: Re: oops report when unexpectedly disconnecting an SBP2 hard disk.
Message-ID: <20030618001149.GC542@hopper.phunnypharm.org>
References: <87znkghq4p.fsf@enki.rimspace.net>
Mime-Version: 1.0
In-Reply-To: <87znkghq4p.fsf@enki.rimspace.net>
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Tue Jun 17 18:20:06 2003
Content-Type: text/plain; charset=us-ascii
Content-Transfer-Encoding: 8bit
Content-Disposition: inline
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Daniel Pittman <daniel@rimspace.net>
Cc: linux1394-devel@lists.sourceforge.net

On Tue, Jun 17, 2003 at 09:58:46PM +1000, Daniel Pittman wrote:
> I managed to suddenly pull my SBP2 hard drive tonight, to my dismay, and
> got these.  Kernel is:
> Linux gavroche 2.5.64 #2 Fri Mar 7 20:11:43 EST 2003 i686 GNU/Linux
> 
> 1394 is from the Linus tree of the time.  I don't care much about the
> errors, but someone may find value...

For starters, 2.5.64 is pretty damn old :) Also, this oops occurs down
in the scsi subsystem. SBP-2 calls scsi_remove_device() like it is
supposed to, so the issue has to be in scsi not removing things down
into the VFS and block layers.

-- 
Debian     - http://www.debian.org/
Linux 1394 - http://www.linux1394.org/
Subversion - http://subversion.tigris.org/
Deqo       - http://www.deqo.com/



