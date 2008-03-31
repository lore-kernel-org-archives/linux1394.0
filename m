Date: Mon, 31 Mar 2008 12:19:30 +0200 (CEST)
From: Thomas Gleixner <tglx@linutronix.de>
Subject: Re: nobody cared about IRQ 19 (firewire, on a HP 2510p notebook)
In-Reply-To: <200803302106.42624.jwilson@redhat.com>
Message-ID: <alpine.LFD.1.10.0803311217550.3219@apollo.tec.linutronix.de>
References: <20080321153952.GA26354@deprecation.cyrius.com>
	<20080330161339.GC28821@deprecation.cyrius.com>
	<47EFD09D.3020906@s5r6.in-berlin.de>
	<200803302106.42624.jwilson@redhat.com>
MIME-Version: 1.0
Content-Type: TEXT/PLAIN; charset=US-ASCII
Content-Transfer-Encoding: 8bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Jarod Wilson <jwilson@redhat.com>
Cc: linux-kernel@vger.kernel.org, Martin Michlmayr <tbm@cyrius.com>, Ingo Molnar <mingo@redhat.com>, "H. Peter Anvin" <hpa@zytor.com>, linux1394-devel@lists.sourceforge.net, Stefan Richter <stefanr@s5r6.in-berlin.de>

On Sun, 30 Mar 2008, Jarod Wilson wrote:
> > I tend to believe it is a problem to be addressed in the x86 platform
> > support, not a driver problem.
> >
> > I Cc'd some random x86 folk...  To rehash the issue:
> >
> >    - Controller: Ricoh Co Ltd R5C832 IEEE 1394 Controller (rev 04)
> >      Board: PM965/GM965/GL960 based
> >      The R5C832 is known to work with ohci1394 according to
> >      http://hardware4linux.info/component/14348/ and other reports.
> 
> Its also known to work with the juju firewire stack -- that's the controller 
> in my own laptop, as well as a few other folks here in the office, all 
> running the new stack.

Hmm, can you please check whether you can reproduce the problem with
the original stack ?

Thanks,

	tglx



