Message-ID: <46A49244.9010402@s5r6.in-berlin.de>
Date: Mon, 23 Jul 2007 13:34:28 +0200
From: Stefan Richter <stefanr@s5r6.in-berlin.de>
MIME-Version: 1.0
Subject: Re: [BUG] firewire: mass-storage i/o-problems
References: <200707222332.12270.andreas.messer@stud-mail.uni-wuerzburg.de>
	<46A3E973.6090701@s5r6.in-berlin.de>
	<20070723063741.GA32240@roarinelk.homelinux.net>
	<46A45B65.9000704@s5r6.in-berlin.de>
	<20070723084505.GB349@roarinelk.homelinux.net>
In-Reply-To: <20070723084505.GB349@roarinelk.homelinux.net>
Content-Type: text/plain; charset=ISO-8859-1
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Manuel Lauss <mano@roarinelk.homelinux.net>
Cc: Andreas Messer <andreas.messer@stud-mail.uni-wuerzburg.de>, linux1394-devel@lists.sourceforge.net, linux-kernel@vger.kernel.org

Manuel Lauss wrote:
> I noticed the failures start when there are 2 concurrent disk accesses
> (copy something from fw disk on shell 1 and it runs fine; start to
> copy something TO the fw disk on shell 2 and a "management write failed"
> error appears after 1-2 sec. with the orb timeout after a looong time)

Most of my tests have been with a single process, but I already tested
several processes at once in parallel too.  But probably only on the
bigger machine where neither the CPU nor the PCI bus (and this might be
important) would become a bottleneck.  I have to test this again on the
smaller machines.
-- 
Stefan Richter
-=====-=-=== -=== =-===
http://arcgraph.de/sr/



