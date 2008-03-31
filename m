Date: Mon, 31 Mar 2008 12:17:40 +0200 (CEST)
From: Thomas Gleixner <tglx@linutronix.de>
Subject: Re: nobody cared about IRQ 19 (firewire, on a HP 2510p notebook)
In-Reply-To: <20080331095729.GI28821@deprecation.cyrius.com>
Message-ID: <alpine.LFD.1.10.0803311213020.3219@apollo.tec.linutronix.de>
References: <20080321153952.GA26354@deprecation.cyrius.com>
	<47E3E2CF.5070408@s5r6.in-berlin.de>
	<47EF757F.9080501@s5r6.in-berlin.de>
	<20080330161339.GC28821@deprecation.cyrius.com>
	<47EFD09D.3020906@s5r6.in-berlin.de>
	<alpine.LFD.1.10.0803302201110.3219@apollo.tec.linutronix.de>
	<20080331095729.GI28821@deprecation.cyrius.com>
MIME-Version: 1.0
Content-Type: TEXT/PLAIN; charset=US-ASCII
Content-Transfer-Encoding: 8bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Martin Michlmayr <tbm@cyrius.com>
Cc: Stefan Richter <stefanr@s5r6.in-berlin.de>, linux1394-devel@lists.sourceforge.net, linux-kernel@vger.kernel.org, "H. Peter Anvin" <hpa@zytor.com>, Ingo Molnar <mingo@redhat.com>

On Mon, 31 Mar 2008, Martin Michlmayr wrote:

> * Thomas Gleixner <tglx@linutronix.de> [2008-03-30 22:10]:
> > Can we please have a full boot log (dmesg) and the output of /proc/interrupts and "lspci -vvv"
> 
> I've attached all of that information.

Do you have CONFIG_NET_POLL_CONTROLLER enabled in your .config ? If
yes, can you please disable it and check whether the problem persists ?

Thanks,
	tglx



