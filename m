Message-ID: <4C1CEA0C.9000705@s5r6.in-berlin.de>
Date: Sat, 19 Jun 2010 18:02:20 +0200
From: Stefan Richter <stefanr@s5r6.in-berlin.de>
MIME-Version: 1.0
Subject: Re: firewire-cdev extensions: multiple iso contexts per fd
References: <20100511161302.GB11700@redhat.com>	<4BE99E10.9090203@s5r6.in-berlin.de>
	<20100511190400.GA17282@redhat.com> <4BEA5C30.5030202@ladisch.de>
	<4BEA6266.7060105@s5r6.in-berlin.de> <4BF10F08.20204@ladisch.de>
	<4C14C870.3040909@s5r6.in-berlin.de> <4C15FA71.1060602@ladisch.de>
In-Reply-To: <4C15FA71.1060602@ladisch.de>
Content-Type: text/plain; charset=ISO-8859-1
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Clemens Ladisch <clemens@ladisch.de>
Cc: linux1394-devel@lists.sourceforge.net, Jay Fenlason <fenlason@redhat.com>

Clemens Ladisch wrote:
> Stefan Richter wrote:
>>     These patches look complete and correct to me; they bring the bulk
>>     of above mentioned +12% LOC.  They bring runtime costs due to
>>     increased kernel text size and, more importantly, additional CPU
>>     utilization --- especially CPU cache misses --- in the queue_iso
>>     path:  Iso context instances need to be lookup up in the IDR,
>>     iso buffer instances need to be looked up in the VMA.
> 
> The biggest thing I don't like about these patches is the amount of
> locking and reference counting that happens, especially during iso
> queueing.

The reference counting by itself might be tolerable, but the locking is
not nice.  If I am not mistaken, a client's queue_iso caller thread
would now be blocked while another thread allocates (or deallocates)
user memory.  The down_read(&mm->mmap_sem) and find_vma(...) in
queue_iso could be replaced by additional bookkeeping of buffers but
that would require more code and would still have some runtime costs
attached (spin_lock_irq(&client->lock), CPU cache misses etc.).

> I feel that the complexity of the code becomes too high, especially
> because this complexity is not a consequence of the FireWire
> architecture itself but of the abstraction that we choose to build
> atop it.
> 
>> (Since Jay and Clemens went through the trouble of writing the patches,
>> I guess they want them in.
> 
> I don't really have a big stake in them, and I like them less after
> I've seen how they turned out.
> 
>> I guess others appreciate it too if a little addition to the kernel
>> simplifies userspace application implementations.
> 
> Libraw1394 already works with multiple fds, and applications that use
> their own code to access firewire-cdev directly probably might want to
> be compatible with older kernels.

This, and I suspect somebody who programs firewire-cdev directly is
likely to have a look at the kernel driver sources to learn how things
work, our fine ABI documentation notwithstanding.  At that moment it is
a help to the programmer if the kernel implementation is as lean and
simple as it possibly can be.
-- 
Stefan Richter
-=====-==-=- -==- =--==
http://arcgraph.de/sr/



