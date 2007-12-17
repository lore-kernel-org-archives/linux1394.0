Date: Mon, 17 Dec 2007 14:49:30 +0100
From: Ingo Molnar <mingo@elte.hu>
Subject: Re: [PATCH] Early boot debugging via FireWire (ohci1394_dma=early)
Message-ID: <20071217134929.GJ1870@elte.hu>
References: <200702101242.48467.ak@suse.de>
	<45CDCDCD.5000609@s5r6.in-berlin.de>
	<alpine.DEB.0.9999.0712040426100.3769@vic.ffii.org>
	<4755D186.20204@s5r6.in-berlin.de>
	<4755D612.1090103@s5r6.in-berlin.de>
	<4755D757.7060002@s5r6.in-berlin.de>
	<alpine.LNX.0.9999-openSUSE-1.0712061732280.21849@jbgna.fhfr.qr>
	<alpine.LNX.0.9999-openSUSE-1.0712061936370.21849@jbgna.fhfr.qr>
MIME-Version: 1.0
In-Reply-To: <alpine.LNX.0.9999-openSUSE-1.0712061936370.21849@jbgna.fhfr.qr>
Content-Type: text/plain; charset=us-ascii
Content-Transfer-Encoding: 8bit
Content-Disposition: inline
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Bernhard Kaindl <bk@suse.de>
Cc: Bernhard Kaindl <bkaindl@ffii.org>, Benjamin Herrenschmidt <benh@kernel.crashing.org>, linux-kernel@vger.kernel.org, Andi Kleen <ak@suse.de>, Stefan Richter <stefanr@s5r6.in-berlin.de>, "H. Peter Anvin" <hpa@zytor.com>, Thomas Gleixner <tglx@linutronix.de>, linux1394-devel@lists.sourceforge.net, Thomas Renninger <trenn@suse.de>


* Bernhard Kaindl <bk@suse.de> wrote:

> Subject of this patch:
> 
> This patch adds a new configuration option, which adds support for a 
> new early_param which gets checked in 
> arch/x86/kernel/setup_{32,64}.c:setup_arch() to decide wether 
> OHCI-1394 FireWire controllers should be initialized and enabled for 
> physical DMA access to allow remote debugging of early problems like 
> issues ACPI or other subsystems which are executed very early.
> 
> If the config option is not enabled, no code is changed, and if the 
> boot paramenter is not given, no new code is executed, and independent 
> of that, all new code is freed after boot, so the config option can be 
> even enabled in standard, non-debug kernels.
> 
> With specialized tools, it is then possible to get debugging 
> information from machines which have no serial ports (notebooks) such 
> as the printk buffer contents, or any data which can be referenced 
> from global pointers, if it is stored below the 4GB limit and even 
> memory dumps of of the physical RAM region below the 4GB limit can be 
> taken without any cooperation from the CPU of the host, so the machine 
> can be crashed early, it does not matter.

cool stuff! I've tentatively added your patch to x86.git (pending more 
review feedback from others), but it already looks quite nice to me.

	Ingo



