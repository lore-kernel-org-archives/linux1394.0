From: Ben Collins <bcollins@debian.org>
Subject: Re: Problems activating the drivers
Message-ID: <20021030003324.GE1521@phunnypharm.org>
References: <3DBF230C.3080800@okstate.edu>
Mime-Version: 1.0
In-Reply-To: <3DBF230C.3080800@okstate.edu>
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Tue Oct 29 16:34:02 2002
Content-Type: text/plain; charset=us-ascii
Content-Transfer-Encoding: 8bit
Content-Disposition: inline
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Jose Sanchez <joseos@okstate.edu>
Cc: linux1394-devel@lists.sourceforge.net

On Tue, Oct 29, 2002 at 06:08:44PM -0600, Jose Sanchez wrote:
> I have suse 8.1 and I have two firewire cameras connected to the 
> computer.  The card is recognized but when I check the status it says 
> that the drivers ieee1394, ohci1394 are not active.  I also try to use 
> the testlibraw and it does not work.  Could you explain me how to 
> activate the drivers?  We are trying to develop an stereo system with 
> this two cameras in linux enviroment.

You need to be more specific, like what commands you are running, the
output you get and the output you expected.

I suspect, at first glance, you need to do "modprobe ohci1394"

-- 
Debian     - http://www.debian.org/
Linux 1394 - http://www.linux1394.org/
Subversion - http://subversion.tigris.org/
Deqo       - http://www.deqo.com/



