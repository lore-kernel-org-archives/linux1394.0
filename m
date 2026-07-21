Date: Tue, 21 Jul 2026 23:53:27 +0900
From: Takashi Sakamoto <o-takashi@sakamocchi.jp>
Subject: Re: [RFC PATCH] firewire: ohci: disable MSI on Agere/LSI FW643 rev 8
Message-ID: <20260721145327.GA7853@sakamocchi.jp>
References: <CAEaDZPyoFMScWqZs+4gUo68pF3pvuaZL+9z_Br=xdXs28POfoQ@mail.gmail.com>
 <20260713104540.GA21068@sakamocchi.jp>
 <7FE68ABC-ABF9-4F36-BEC2-7BBF7CC9ED7E@paranoici.org>
 <CAEaDZPxLYduYoFTHOPKuH8d5jyAkMpxKcR2qgChpkPBx0ewa5w@mail.gmail.com>
 <940B5028-4827-4293-9215-B628ED086AC5@paranoici.org>
 <CAEaDZPxw71F=aomWOTimEQnR6gfe7M9tKDM_HO4XV8qDp3B5Tw@mail.gmail.com>
MIME-Version: 1.0
In-Reply-To: <CAEaDZPxw71F=aomWOTimEQnR6gfe7M9tKDM_HO4XV8qDp3B5Tw@mail.gmail.com>
Content-Type: text/plain; charset=us-ascii
Content-Transfer-Encoding: 8bit
Content-Disposition: inline
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Tchirek Afra <yhyhyhyhgsgsgsgs@gmail.com>
Cc: areyouloco@paranoici.org, linux1394-devel@lists.sourceforge.net

Hi,

On Sun, Jul 19, 2026 at 01:22:40PM -0700, Tchirek Afra wrote:
> While reading ohci.c, I also found commit 0d12f095b439:
> 
> https://github.com/torvalds/linux/commit/0d12f095b439
> 
> It enabled busReset in the initial interrupt setup. My failed dump had
> busReset and selfIDComplete pending after the MSI counter stopped, so
> there may be a timing issue there as well. I want to understand that
> before sending a v2.

It's the part of series to support tracepoints events[1]. The reason is
to handle the busReset event in 'trace_irq()'[2] for 'irq' event of
'firewire_ohci' subsystem in Linux tracepoints framework. It depends on
userspace operation, and to obsolete the 'debug' module parameter.

As you know, during handling selfIDComplete event, the busReset event
should be suppressed. But except for the suppression, it has no side
effect to enable busReset event as long as I know. However, I'll check
1394 OHCI specification later so that there is no overlooking.

[1] https://lore.kernel.org/lkml/20240501073238.72769-1-o-takashi@sakamocchi.jp/
[2] https://git.kernel.org/pub/scm/linux/kernel/git/torvalds/linux.git/tree/drivers/firewire/ohci.c?h=v7.1#n2076


Thanks

Takashi Sakamoto



