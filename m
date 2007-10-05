Date: Fri, 5 Oct 2007 09:08:17 +0200
From: Pavel Machek <pavel@ucw.cz>
Subject: Re: regression: fireware causes oops during system
Message-ID: <20071005070817.GA8821@elf.ucw.cz>
References: <20070911190043.GA1577@elf.ucw.cz> <200709162152.24793.rjw@sisk.pl>
	<46ED8AD0.2040004@s5r6.in-berlin.de>
	<200709162216.02448.rjw@sisk.pl>
MIME-Version: 1.0
In-Reply-To: <200709162216.02448.rjw@sisk.pl>
Content-Type: text/plain; charset=us-ascii
Content-Transfer-Encoding: 8bit
Content-Disposition: inline
List-Id: <linux1394-devel.lists.sourceforge.net>
To: "Rafael J. Wysocki" <rjw@sisk.pl>
Cc: Ingo Molnar <mingo@elte.hu>, Stefan Richter <stefanr@s5r6.in-berlin.de>, linux1394-devel@lists.sourceforge.net, kernel list <linux-kernel@vger.kernel.org>, Ben Collins <ben.collins@ubuntu.com>

Hi!

> > This commit is certainly OK, as it should merely preserve status quo.
> > Also note that Pavel wrote in his initial post that the problem became
> > apparent way after -rc1.  Full quote:
> > 
> > | I noticed empty suspend stopped working around 2.6.23-rc4, and it is
> > | still present in 2.6.23-rc6. To reproduce
> > |
> > | swapoff -a
> > | echo disk > /sys/power/state
> > | echo disk > /sys/power/state
> > |
> > | Unsetting
> > |
> > | CONFIG_IEEE1394=y
> > |
> > | solves the problem.
> 
> Yes.
> 
> I thought that there might be a later change that exposed a bug in it.
> 
> Hm.  Pavel, can you do
> 
> # echo test > /sys/power/disk
> # echo disk > /sys/power/state
> 
> and see what happens?

root@amd:~# echo test  > /sys/power/disk
root@amd:~# echo disk > /sys/power/state
root@amd:~# echo disk > /sys/power/state

Produces nothing interesting... I also did few hibernation/resume
cycles, and everything seems to work ok. But when I do swapoff then
try to hibernate, it fails on second try. Weird.
								Pavel
-- 
(english) http://www.livejournal.com/~pavelmachek
(cesky, pictures) http://atrey.karlin.mff.cuni.cz/~pavel/picture/horses/blog.html



