Subject: Re: Interrupt sharing causing I/O errors when writing to Firewire IDE 
 disks?
In-Reply-To: Message from Ben Collins <bcollins@debian.org> 
   of "Tue, 21 Oct 2003 10:38:33 EDT." <20031021143833.GD518@phunnypharm.org> 
References: <20031021141448.W70594@newt.phys.unsw.edu.au>  
 <20031021143833.GD518@phunnypharm.org>
Mime-Version: 1.0
From: Jonathan Buzzard <jonathan@buzzard.me.uk>
Message-Id: <E1AC3th-0000X0-00@jelly.buzzard.me.uk>
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Tue Oct 21 21:44:06 2003
Content-Type: text/plain; charset=us-ascii
Content-Transfer-Encoding: 8bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Ben Collins <bcollins@debian.org>
Cc: "Michael C. B. Ashley" <mcba@phys.unsw.edu.au>, linux1394-devel@lists.sourceforge.net, linux1394-user@lists.sourceforge.net


bcollins@debian.org said:
> Please test the latest code I just committed to the linux-2.4 branch
> as of last night. I am pretty sure it will fix your problem. 

Unlikely. As recent as two weeks ago it was still causing problems.
My eventual fix was a different Firewire card in my laptop. That
said I have a card that can be guaranteed to blow up, even does
it under Windows. I test it under Linux every time I upgrade to
a more recent revision of the code. Last test was a couple of
weeks ago :(

Though this is with a 2.4.x kernel and not some 2.6 test thingy.

Mind you I have now have another problem, and not sure if it is
a Firewire or a filesystem problem. The basics is on my Laice d2
250GB drive, which has a single FAT32 filesystem on it, things go
wrong under Linux writing to the drive now it has about 135GB of
data on it. The files all disappear, and running chkdsk from Windows
2000 finds all the files as lost clusters. Anyone any idea who
I should be point fingers at?

JAB.

-- 
Jonathan A. Buzzard                 Email: jonathan (at) buzzard.me.uk
Northumberland, United Kingdom.       Tel: +44 1661-832195





