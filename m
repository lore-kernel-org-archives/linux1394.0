Date: Tue, 1 Apr 2008 09:20:31 +0200 (CEST)
From: Thomas Gleixner <tglx@linutronix.de>
Subject: Re: nobody cared about IRQ 19 (firewire, on a HP 2510p notebook)
In-Reply-To: <20080331144415.GA2604@deprecation.cyrius.com>
Message-ID: <alpine.LFD.1.10.0804010913160.3219@apollo.tec.linutronix.de>
References: <20080321153952.GA26354@deprecation.cyrius.com>
	<47E3E2CF.5070408@s5r6.in-berlin.de>
	<47EF757F.9080501@s5r6.in-berlin.de>
	<20080330161339.GC28821@deprecation.cyrius.com>
	<47EFD09D.3020906@s5r6.in-berlin.de>
	<alpine.LFD.1.10.0803302201110.3219@apollo.tec.linutronix.de>
	<20080331095729.GI28821@deprecation.cyrius.com>
	<alpine.LFD.1.10.0803311213020.3219@apollo.tec.linutronix.de>
	<20080331144415.GA2604@deprecation.cyrius.com>
MIME-Version: 1.0
Content-Type: TEXT/PLAIN; charset=US-ASCII
Content-Transfer-Encoding: 8bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Martin Michlmayr <tbm@cyrius.com>
Cc: LKML <linux-kernel@vger.kernel.org>, Stefan Richter <stefanr@s5r6.in-berlin.de>, "H. Peter Anvin" <hpa@zytor.com>, Jon Masters <jonathan@jonmasters.org>, linux1394-devel@lists.sourceforge.net, Ingo Molnar <mingo@redhat.com>

On Mon, 31 Mar 2008, Martin Michlmayr wrote:
> * Thomas Gleixner <tglx@linutronix.de> [2008-03-31 12:17]:
> > > I've attached all of that information.
> > 
> > Do you have CONFIG_NET_POLL_CONTROLLER enabled in your .config ? If
> > yes, can you please disable it and check whether the problem persists ?
> 
> CONFIG_NET_POLL_CONTROLLER was indeed set.  When I disable it, the
> problem goes away.
> 
> What does that mean?

E1000e does in e1000_netpoll():

       disable_irq(adapter->pdev->irq); 
       ...
       enable_irq(adapter->pdev->irq); 

The network card interrupt is rerouted to a legacy interrupt on
irq_disable(), in your case irq 19.

Sigh, there is not much we can do about that...

@Jon: Any idea ? Can you please gather some more info about that
oddity. It will come back... :(

Thanks,

	tglx



