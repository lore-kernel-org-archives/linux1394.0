Subject: Re: 2.6.20-rc2: kernel BUG at include/asm/dma-mapping.h:110!
From: Kyuma Ohta <whatisthis@jcom.home.ne.jp>
In-Reply-To: <jey7oowgdo.fsf@sykes.suse.de>
References: <je7iwa1l8a.fsf@sykes.suse.de>
	<1167550089.12593.11.camel@melchior>  <jey7oowgdo.fsf@sykes.suse.de>
Date: Tue, 02 Jan 2007 12:21:49 +0900
Message-Id: <1167708109.12382.26.camel@melchior>
Mime-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Andreas Schwab <schwab@suse.de>
Cc: Linux Kernel ML <linux-kernel-owner@vger.kernel.org>, Linux1394-devel ML <linux1394-devel@lists.sourceforge.net>

Dear Andrew and developpers of ieee1394 driver for linux,


On 2006-12-31 (Sun) 10:42 +0100 , Andreas Schwab Wrote:
> Kyuma Ohta <whatisthis@jcom.home.ne.jp> writes:
> 
> > Same issue has happened on kernel 2.6.20-rc* for x86_64 PC-Compatible
> > architecture,too.
> > So, I'm checking driver,maybe contents of argment 
> > of dma-structure in *old style* Firewire driver :-(, 
> > but I still not found where is *really* bad.
> > Please help!
> 
> Please read the follow-ups.
> 
> Andreas.
> 

Thanks for information,I read this thread by your inform.

Now,I'm testing 2.6.20-rc3 for x86_64, submitted patch for this issue;
"Fault has happened  in 'cleanuped' sbp2/1394 module in *not 32bit*
architecture hardwares ."

As result of, sbp2 driver in 2.6.20-rc3 is seems to running 
w/o any faults,but communication both host and harddrive(s) 
was seems to be unstable yet :-(
Sometimes confuse packets,such as *very* older 1394 driver :-(

But,Very Thanx! and Regards,

Ohta









