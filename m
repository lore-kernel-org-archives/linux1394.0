Date: Mon, 31 Mar 2008 12:28:52 +0200
From: Martin Michlmayr <tbm@cyrius.com>
Subject: Re: nobody cared about IRQ 19 (firewire, on a HP 2510p notebook)
Message-ID: <20080331102852.GJ28821@deprecation.cyrius.com>
References: <20080321153952.GA26354@deprecation.cyrius.com>
	<20080330161339.GC28821@deprecation.cyrius.com>
	<47EFD09D.3020906@s5r6.in-berlin.de>
	<200803302106.42624.jwilson@redhat.com>
	<alpine.LFD.1.10.0803311217550.3219@apollo.tec.linutronix.de>
MIME-Version: 1.0
In-Reply-To: <alpine.LFD.1.10.0803311217550.3219@apollo.tec.linutronix.de>
Content-Type: text/plain; charset=us-ascii
Content-Transfer-Encoding: 8bit
Content-Disposition: inline
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Thomas Gleixner <tglx@linutronix.de>
Cc: linux-kernel@vger.kernel.org, Ingo Molnar <mingo@redhat.com>, "H. Peter Anvin" <hpa@zytor.com>, linux1394-devel@lists.sourceforge.net, Stefan Richter <stefanr@s5r6.in-berlin.de>

* Thomas Gleixner <tglx@linutronix.de> [2008-03-31 12:19]:
> > >      Board: PM965/GM965/GL960 based
> > >      The R5C832 is known to work with ohci1394 according to
> > >      http://hardware4linux.info/component/14348/ and other reports.
> > 
> > Its also known to work with the juju firewire stack -- that's the controller 
> > in my own laptop, as well as a few other folks here in the office, all 
> > running the new stack.
> 
> Hmm, can you please check whether you can reproduce the problem with
> the original stack ?

I get virtually the same message with the old and new stack.
-- 
Martin Michlmayr
http://www.cyrius.com/



