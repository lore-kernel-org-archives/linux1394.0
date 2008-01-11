Message-ID: <47879BCC.9090109@s5r6.in-berlin.de>
Date: Fri, 11 Jan 2008 17:39:40 +0100
From: Stefan Richter <stefanr@s5r6.in-berlin.de>
MIME-Version: 1.0
Subject: Re: [PATCH] firewire: fw-ohci: v4 Dynamically allocate buffers for
	DMA descriptors
References: <1199658102.30959.10.camel@pisces.mit.edu>	<59ad55d30801100725k44014236m2469e94d5aae3cf7@mail.gmail.com>
	<478791A1.2050001@redhat.com>
In-Reply-To: <478791A1.2050001@redhat.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Jarod Wilson <jwilson@redhat.com>
Cc: linux1394-devel@lists.sourceforge.net

Jarod Wilson wrote:
> I like it too. Only complaint I have at the moment is that it triggers lockdep
> spew with lockdep validation turned on. Dunno if its a valid complaint, or if
> there's simply some lockdep annotation required...
> 
> 
> =============================================
> [ INFO: possible recursive locking detected ]
> 2.6.24-0.147.rc7.git2.fc9.fw #1
> ---------------------------------------------
> swapper/0 is trying to acquire lock:
>  (&q->lock){++..}, at: [<ffffffff8102e710>] __wake_up+0x22/0x4f
> 
> but task is already holding lock:
>  (&q->lock){++..}, at: [<ffffffff8102e710>] __wake_up+0x22/0x4f
[...]

Looks just as invalid to me as this older lockdep trace:
https://bugzilla.redhat.com/show_bug.cgi?id=323411
(October 2007, 2.6.23-0.222.rc9.git4.fc8, 2.6.23-1.fc8)

__wake_up will never ever run recursively.
I once (or twice?) inquired at LKML but didn't get an echo.
-- 
Stefan Richter
-=====-==--- ---= -=-==
http://arcgraph.de/sr/



