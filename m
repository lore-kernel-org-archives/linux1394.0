From: Ben Collins <bcollins@debian.org>
Subject: Re: Interrupt sharing causing I/O errors when writing to Firewire IDE disks?
Message-ID: <20031021211519.GH518@phunnypharm.org>
References: <20031021141448.W70594@newt.phys.unsw.edu.au> <20031021143833.GD518@phunnypharm.org> <E1AC3th-0000X0-00@jelly.buzzard.me.uk>
Mime-Version: 1.0
In-Reply-To: <E1AC3th-0000X0-00@jelly.buzzard.me.uk>
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Wed Oct 22 00:09:11 2003
Content-Type: text/plain; charset=us-ascii
Content-Transfer-Encoding: 8bit
Content-Disposition: inline
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Jonathan Buzzard <jonathan@buzzard.me.uk>
Cc: "Michael C. B. Ashley" <mcba@phys.unsw.edu.au>, linux1394-devel@lists.sourceforge.net, linux1394-user@lists.sourceforge.net

On Tue, Oct 21, 2003 at 10:18:33PM +0100, Jonathan Buzzard wrote:
> 
> 
> bcollins@debian.org said:
> > Please test the latest code I just committed to the linux-2.4 branch
> > as of last night. I am pretty sure it will fix your problem. 
> 
> Unlikely. As recent as two weeks ago it was still causing problems.
> My eventual fix was a different Firewire card in my laptop. That
> said I have a card that can be guaranteed to blow up, even does
> it under Windows. I test it under Linux every time I upgrade to
> a more recent revision of the code. Last test was a couple of
> weeks ago :(

As recent as last night I applied a fix that might fix your problem.

> Though this is with a 2.4.x kernel and not some 2.6 test thingy.
> 
> Mind you I have now have another problem, and not sure if it is
> a Firewire or a filesystem problem. The basics is on my Laice d2
> 250GB drive, which has a single FAT32 filesystem on it, things go
> wrong under Linux writing to the drive now it has about 135GB of
> data on it. The files all disappear, and running chkdsk from Windows
> 2000 finds all the files as lost clusters. Anyone any idea who
> I should be point fingers at?

If you can do:

dd if=/dev/sda of=/dev/null

Where /dev/sda is your firewire drive. Run this to completion (it is
read-only, and wont ruin data). If you do so without errors, then there
is nothing wrong with the 1394 code or sbp2, and I would blame the fat32
support.

-- 
Debian     - http://www.debian.org/
Linux 1394 - http://www.linux1394.org/
Subversion - http://subversion.tigris.org/
WatchGuard - http://www.watchguard.com/



