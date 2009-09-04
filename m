Date: Fri, 4 Sep 2009 18:39:51 +0200 (CEST)
From: Stefan Richter <stefanr@s5r6.in-berlin.de>
Subject: Re: Ooops with 2.6.31-rc7
In-Reply-To: <4AA119A5.9000105@cam.ac.uk>
Message-ID: <tkrat.c6382d44c1c0be7c@s5r6.in-berlin.de>
References: <4AA119A5.9000105@cam.ac.uk>
MIME-Version: 1.0
Content-Type: TEXT/PLAIN; CHARSET=us-ascii
Content-Transfer-Encoding: 8bit
Content-Disposition: INLINE
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Jonathan Cameron <jic23@cam.ac.uk>
Cc: linux1394-devel@lists.sourceforge.net

Jonathan Cameron wrote:
> Attempting to get images from a camera (in coriander
> or our own software) didn't get any, then on closing
> (or killing) software got the following oops.  Given
> it killed the machine I've only got what it happened
> to be logging.  This is repeatable. I'm just building
> a 2.6.30.5 kernel with a patch removing dual buffer
> support (needed for this machine)
> 
> This is repeatable across multiple reboots.
[...]
> Sep  4 15:22:19 jic23-laptop2 kernel: [  128.477157] EIP: 0060:[<f7d7f11f>] EFLAGS: 00010282 CPU: 0
> Sep  4 15:22:19 jic23-laptop2 kernel: [  128.477165] EIP is at ohci_cancel_packet+0x84/0xc1 [firewire_ohci]
> Sep  4 15:22:19 jic23-laptop2 kernel: [  128.477167] EAX: ffffffff EBX: f6c79e3c ECX: 00000011 EDX: f663d000
> Sep  4 15:22:19 jic23-laptop2 kernel: [  128.477170] ESI: f663d000 EDI: f663d000 EBP: 00000000 ESP: f6c77cdc
> Sep  4 15:22:19 jic23-laptop2 kernel: [  128.477172]  DS: 007b ES: 007b FS: 00d8 GS: 00e0 SS: 0068
> Sep  4 15:22:19 jic23-laptop2 kernel: [  128.477179]  00000020 ffffffff 275b7fee f6c79e28 00000000 f663d000 00000000 f7d68841
> Sep  4 15:22:19 jic23-laptop2 kernel: [  128.477185] <0> f6c77d40 ffc218b0 ffc26000 f663d080 00000246 0000ffc2 f663d030 275b7fee
> Sep  4 15:22:19 jic23-laptop2 kernel: [  128.477191] <0> f663dd9c f6c77e3c 00000000 f663d000 f7d7f588 f663dd9c 00000246 f663d000
> Sep  4 15:22:19 jic23-laptop2 kernel: [  128.477214]  [<f7d68841>] ? fw_core_handle_response+0x107/0x13c [firewire_core]
> Sep  4 15:22:19 jic23-laptop2 kernel: [  128.477227]  [<f7d7f588>] ? at_context_transmit+0x214/0x4a1 [firewire_ohci]
> Sep  4 15:22:19 jic23-laptop2 kernel: [  128.477239]  [<f7d6903f>] ? fw_send_request+0x203/0x21d [firewire_core]
> Sep  4 15:22:19 jic23-laptop2 kernel: [  128.477253]  [<f7d68dea>] ? transaction_callback+0x0/0x52 [firewire_core]
> Sep  4 15:22:19 jic23-laptop2 kernel: [  128.477267]  [<f7d690f4>] ? fw_run_transaction+0x9b/0xe6 [firewire_core]
[...]

What if you replace

	if (packet->payload_bus)
by
	if (0)

in ohci_cancel_packet?
-- 
Stefan Richter
-=====-==--= =--= --=--
http://arcgraph.de/sr/




