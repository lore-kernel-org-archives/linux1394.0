Subject: re: [patch] raw1394: fix locking in the presence of SMP and
	interrupts
From: Andy Wingo <wingo@pobox.com>
In-Reply-To: <200510121303.01912.tal@vextech.net>
References: <200510121303.01912.tal@vextech.net>
Message-Id: <1129139243.27061.14.camel@localhost.localdomain>
Mime-Version: 1.0
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Wed Oct 12 10:49:39 2005
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: "Tony A. Lambley" <tal@vextech.net>
Cc: linux1394-devel@lists.sourceforge.net

Hi Tony,

On Wed, 2005-10-12 at 13:03 -0400, Tony A. Lambley wrote:
> I used to be able to lock a machine on demand with dvgrab like this:
> 
> while [ 1 ]; do dvgrab --format jpeg cam --duration 0.01
> --jpeg-overwrite; done
> 
> A few frames would be taken and then the system froze. The dvgrab maintainers 
> appear to have updated this to work around the kernel bug.

They use a different iso receive api now from what I know. The old API
doesn't seem to be very well tested on SMP.

> I believe the problem lies with asynchronous access. My dvgrab test would 
> capture a small number of images then the system would be frozen (no 
> networking, no SysReq etc). I noted that SMP kernels died quicker than 
> non-SMP. Streaming data from the camera never has this problem, just grabbing 
> single frames.

You got non-SMP kernels to die? That's surprising. The deadlocks I was
seeing involved spinlocks, which are compiled out of the non-SMP
kernels. It could have been something regarding interript safety, but
that shouldn't deadlock...

> What happened with gnomemeeting with AVC plugin was that a few seconds of 
> frames being displayed (a bit lagged), and then the image froze. The system 
> was still usable, but access to raw1394 was not. Trying to rmmod raw1394 and 
> modprobing it didn't help. But a new message appeared in the term when 
> launching gnomemeeting:
> rom1394_0 warning: read failed: 0x0000fffff0000414
> 
> dmesg had a few:
> ohci1394: fw-host0: IR legacy activated
> printk: 40 messages suppressed.

These IR legacy things have to do with the iso receive api that dvgrab
used to use, afaik. Normal. Indicates that gnomemeeting is using the old
API.

> followed by several:
> ieee1394: unsolicited response packet received - no tlabel match 

strange

> I unplugging the camera and the system froze the machine.

Switch to a console before doing this; it could be the NMI watchdog will
give you a backtrace in 5 seconds.

Regards,
-- 
Andy Wingo
http://wingolog.org/




