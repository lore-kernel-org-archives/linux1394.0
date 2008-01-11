Date: Fri, 11 Jan 2008 20:36:32 +0100 (CET)
From: Stefan Richter <stefanr@s5r6.in-berlin.de>
Subject: Re: [PATCH] firewire: fw-ohci: v4 Dynamically allocate buffers for
	DMA descriptors
In-Reply-To: <4787C0F9.9060207@redhat.com>
Message-ID: <tkrat.5d315924294b153a@s5r6.in-berlin.de>
References: <1199658102.30959.10.camel@pisces.mit.edu>
	<59ad55d30801100725k44014236m2469e94d5aae3cf7@mail.gmail.com>
	<478791A1.2050001@redhat.com> <47879BCC.9090109@s5r6.in-berlin.de>
	<4787C0F9.9060207@redhat.com>
MIME-Version: 1.0
Content-Type: TEXT/PLAIN; CHARSET=us-ascii
Content-Transfer-Encoding: 8bit
Content-Disposition: INLINE
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Jarod Wilson <jwilson@redhat.com>
Cc: linux1394-devel@lists.sourceforge.net

Jarod Wilson wrote:
> Stefan Richter wrote:
>> Jarod Wilson wrote:
>>> swapper/0 is trying to acquire lock:
>>>  (&q->lock){++..}, at: [<ffffffff8102e710>] __wake_up+0x22/0x4f
>>>
>>> but task is already holding lock:
>>>  (&q->lock){++..}, at: [<ffffffff8102e710>] __wake_up+0x22/0x4f
>> [...]
>> 
>> Looks just as invalid to me as this older lockdep trace:
>> https://bugzilla.redhat.com/show_bug.cgi?id=323411
>> (October 2007, 2.6.23-0.222.rc9.git4.fc8, 2.6.23-1.fc8)
>> 
>> __wake_up will never ever run recursively.

Wrong, __wake_up does call one function, wait_queue_t.func, so there is
a hole for recursion.

>> I once (or twice?) inquired at LKML but didn't get an echo.
> 
> Seems perhaps somehow it can, there's a bit of recent discussion about it on lkml:
> 
> http://groups.google.com/group/fa.linux.kernel/browse_thread/thread/536c547f11b2fbfd/2d9f8844428cda6c?lnk=raot
> 
> However, despite the lockdep spew, I think I wanna give the thumbs up to this
> patch anyway, because I think it definitely does a lot more good than harm,
> given that my ohci 1.0 controllers (and yours) can now do iidc streaming
> w/this patch.

Ah, OK, so it's the ep_poll_ stuff and hence other people's problem. :-)
-- 
Stefan Richter
-=====-==--- ---= -=-==
http://arcgraph.de/sr/




