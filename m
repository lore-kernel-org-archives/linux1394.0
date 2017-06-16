Subject: Re: [PATCH] firewire: ohci: fix IRQ handling for PCIe cards
References: <20170616080538.11564-1-stephan.gatzka@gmail.com>
From: Clemens Ladisch <clemens@ladisch.de>
Message-ID: <1cdccb21-864e-a4d2-a627-96af2c6fcb94@ladisch.de>
Date: Fri, 16 Jun 2017 12:27:52 +0200
MIME-Version: 1.0
In-Reply-To: <20170616080538.11564-1-stephan.gatzka@gmail.com>
Content-Language: en-US
Content-Type: text/plain; charset=us-ascii
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Stephan Gatzka <stephan.gatzka@gmail.com>
Cc: linux1394-devel@lists.sourceforge.net

Stephan Gatzka wrote:
> It seems that the transition from
> OHCI1394_IntEventClear == 0 to OHCI1394_IntEventClear != 0 signals an
> MSI. If OHCI1394_IntEventClear is already != 0 and another event comes
> up in the OHCI hardware, no new MSI is signaled.
>
> This patch circumvents the problem by reading OHCI1394_IntEventClear and
> resetting OHCI1394_IntEventClear in a loop until OHCI1394_IntEventClear
> gets 0.

But is it really necessary to wrap the entire interrupt handler in the
loop?

> The problem was seen and investigated using the TI XIO and the LSI-643
> on both x86 and ARM systems. After applying the patch both systems run
> stable.

TI XIO controllers are a PCI 1394 controller duct-taped to a PCI/PCIe
bridge; they do not use MSI and, in theory, are not affected by this
patch.

> +	while (event != 0) {
> +		/*
> +		 * busReset and postedWriteErr must not be cleared yet
> +		 * (OHCI 1.1 clauses 7.2.3.2 and 13.2.8.1)
> +		 */
> +		reg_write(ohci, OHCI1394_IntEventClear,
> +				event & ~(OHCI1394_busReset | OHCI1394_postedWriteErr));
> ...
> +		event = reg_read(ohci, OHCI1394_IntEventClear);
> +	}

Did you test the handling of OHCI1394_busReset (module parameter debug=8)?


Regards,
Clemens



