Date: Fri, 22 Feb 2013 19:34:18 +0100
From: Stefan Richter <stefanr@s5r6.in-berlin.de>
Subject: Re: function call fw_iso_resource_mange(..) (core-iso.c) doesnotreturn
Message-ID: <20130222193418.4752a7a0@stein>
In-Reply-To: <5127270B.8020505@kabelmail.de>
References: <512726B2.1050901@kabelmail.de>
	<5127270B.8020505@kabelmail.de>
Mime-Version: 1.0
Content-Type: text/plain; charset=US-ASCII
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Ralf Moder <ralf.moder@kabelmail.de>
Cc: linux1394-devel@lists.sourceforge.net

On Feb 22 Ralf Moder wrote:
> >>> Detailed investigations have revealed that:
> >>>
> >>> The deadlock occurs whenever several bus resets occur in rapid succession.
> >>> The self-id-complete interrupt is therefore repeatedly triggered and
> >>> queue_work () is called. I have now printed the return value of
> >>> queue_work () and if this function returns 0, this leads to deadlock.
[...]
> > I once  changed  the  worklet  again  in  a tasklet  and  the result:
> > the  deadlock  no longer occurs
> 
> I have given  now  bus_reset_work()  its own  workqueue, and  not  the global
> "fw_workqueue".  The result: the deadlock no longer occurs.

(Hmmm... might there be a pair of work items waiting for each other?)

Which kernel version are you working with?
How many CPU cores do you run this on?
Which CONFIG_PREEMPT(...) option do you have set?
Are you running a custom firewire kernel driver (not counting your
mentioned modification to firewire-ohci)?
-- 
Stefan Richter
-=====-===-= --=- =-==-
http://arcgraph.de/sr/



