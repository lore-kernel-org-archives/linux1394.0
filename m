Message-ID: <4C0DEC1C.7040207@ladisch.de>
Date: Tue, 08 Jun 2010 09:07:08 +0200
From: Clemens Ladisch <clemens@ladisch.de>
MIME-Version: 1.0
Subject: Re: low latency abilities of the firewire drivers;
	where to use GFP_NOIO allocations?
References: <tkrat.eef71765e28bd87b@s5r6.in-berlin.de>
	<4C0CD418.10505@ladisch.de> <4C0D670E.1050308@s5r6.in-berlin.de>
In-Reply-To: <4C0D670E.1050308@s5r6.in-berlin.de>
Content-Type: text/plain; charset=us-ascii
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Stefan Richter <stefanr@s5r6.in-berlin.de>
Cc: linux1394-devel@lists.sourceforge.net

Stefan Richter wrote:
> Clemens Ladisch wrote:
> > Latencies matter only during streaming.  None of the listed allocations
> > happen during streaming (i.e., in FW_CDEV_IOC_QUEUE_ISO).
> 
> If a userspace process has an iso handler thread and an async
> communications thread (possibly using different fd instances for them,
> to avoid iso events and transaction closure events coming serially), and
> one of the threads is blocked in the kernel, the other thread will
> sstill be run if it runable, won't it?

poll_wait() and wait_event_interruptible() suspend the current task
(the process/thread that called into the driver).  The kernel wouldn't
even know that the other task (thread) is somehow related to the same
underlying device.


Regards,
Clemens



