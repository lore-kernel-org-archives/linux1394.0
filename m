Subject: Re: khpsbpkt: kfree_skb passed an skb still on a list
References: <orn066kygo.fsf@livre.redhat.lsd.ic.unicamp.br>
	<or65clahs5.fsf@free.redhat.lsd.ic.unicamp.br>
	<orfzbo3bwj.fsf@free.redhat.lsd.ic.unicamp.br>
	<200403311750.40194.dtor_core@ameritech.net>
	<20040401060225.GA11850@core.prvt.inr.net>
	<or65cglxpy.fsf@livre.redhat.lsd.ic.unicamp.br>
From: Alexandre Oliva <oliva@lsd.ic.unicamp.br>
In-Reply-To: <or65cglxpy.fsf@livre.redhat.lsd.ic.unicamp.br>
Message-ID: <or7jwwl0ai.fsf@livre.redhat.lsd.ic.unicamp.br>
MIME-Version: 1.0
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Sat Apr  3 22:35:02 2004
Content-Type: text/plain; charset=us-ascii
Content-Transfer-Encoding: 8bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Dmitry Torokhov <dtor_core@ameritech.net>
Cc: linux1394-devel@lists.sourceforge.net, Ben Collins <bcollins@debian.org>

On Apr  3, 2004, Alexandre Oliva <oliva@lsd.ic.unicamp.br> wrote:

> Same here.  My RAID1 arrangement with two external Firewire disks
> survived an all-nighter with this patch.  Yay!  Thanks,

Spoke too soon :-(

I ran into a problem with similar symptoms to the ones I used to have
before early this evening: apparently one of the disks entered
power-save mode (lots of aborted sbp2 commands messages) and its raid
member was marked as faulty, but the system kept happily going.  A few
hours later, the other disk experienced a similar sequence of aborted
sbp2 commands, a SCSI error and then the whole raid device became
unavailable, and the ext3 filesystem had a journal I/O commit error
and was remounted R/O.

No stack trace at this time, except for the ext3 journal commit
failure after the raid device became unavailable :-(

-- 
Alexandre Oliva             http://www.ic.unicamp.br/~oliva/
Red Hat Compiler Engineer   aoliva@{redhat.com, gcc.gnu.org}
Free Software Evangelist  oliva@{lsd.ic.unicamp.br, gnu.org}



