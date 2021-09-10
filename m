Date: Fri, 10 Sep 2021 13:55:41 +0200
From: Sebastian Andrzej Siewior <bigeasy@linutronix.de>
Subject: Re: firewire-ohci fails to initialize Texas Instruments
 XIO2213A/B/XIO2221 based controller on realtime kernels [5.4.91-rt50,
 5.10.8-rt24]
Message-ID: <20210910115541.jjf3fovv4v3etvde@linutronix.de>
References: <YB3TLNN39/XhUyUY@hmbx> <YB+5tdIpbTfnDnIi@hmbx>
 <20210208091940.csuyf7l73n4ofpmz@linutronix.de>
 <YCl28sXo7LEyCK8y@hmbx>
 <20210218083849.iitcrhdgv2oajfhv@linutronix.de>
 <20210218092751.ahn262llcpp2loz7@linutronix.de>
 <20210308141210.yoa37dsc26p4jsim@linutronix.de>
 <YEkMvjJt/Vu9Jbgu@hmbx> <YTfy7pLhWkTOn+aI@hmbx>
 <YTgdLkTs7wEmj8fh@workstation>
MIME-Version: 1.0
In-Reply-To: <YTgdLkTs7wEmj8fh@workstation>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: 8bit
Content-Disposition: inline
List-Id: <linux1394-devel.lists.sourceforge.net>
To: David Runge <dave@sleepmap.de>, Kristian Hoegsberg <krh@bitplanet.net>, linux1394-devel@lists.sourceforge.net, linux-rt-users@vger.kernel.org, "Ahmed S. Darwish" <a.darwish@linutronix.de>

On 2021-09-08 11:17:18 [+0900], Takashi Sakamoto wrote:
> Hi,
Hi,

> According to the log, the task of 'pipewire-media-:2554' is blocked during
> 122 seconds by call of 'wait_for_completion()' in code of
> 'fw_run_transaction()'. This is odd in two points of transaction service
> programmed in Linux FireWire subsystem:
> 
> 1. The process context should be awakened by softIRQ context, which should
>    be scheduled by hwIRQ context for hardware interrupt of OHCI 1394
>    controller.
> 2. Even if the softIRQ context is not invoked, the process context
>    should be awakened by wheel timer context, which is scheduled to finish
>    the transaction several jiffies later (originally prepared for the case
>    of split-transaction). In the case, the result of transaction is
>    'RCODE_CANCELLED'.


Side note: David is using PREEMPT_RT and his problem can be reduced to
plain vanilla with `threadirqs' boot option. Back in February I sent him
a patch [0] which inlines the tasklet job as I assumed it is not good
reset the IRQ-event in the tasklet/workqueue. It seemed to improve the
situtation as it recognized the device attached to the bus but ended
then in the same timeout behaviour as now.

[0] https://https://lkml.kernel.org/r/.kernel.org/all/20210218083849.iitcrhdgv2oajfhv@linutronix.de/

> Thanks
> 
> Takashi Sakamoto

Sebastian



