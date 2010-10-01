Subject: Re: Status of ohci1934_earlyinit?
From: Maxim Levitsky <maximlevitsky@gmail.com>
In-Reply-To: <1285950341.21917.42.camel@thor>
References: <1285950341.21917.42.camel@thor>
Date: Fri, 01 Oct 2010 18:35:22 +0200
Message-ID: <1285950922.1636.6.camel@maxim-laptop>
Mime-Version: 1.0
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Peter Hurley <phurley@charter.net>
Cc: Linux 1394 dev list <linux1394-devel@lists.sourceforge.net>

On Fri, 2010-10-01 at 12:25 -0400, Peter Hurley wrote:
> What is the status of development on ohci1394_earlyinit? Is there any
> active development there? With the retirement of ohci1394 in the next
> kernel release, where is that code going to go?
> 
> The reason for these questions is that I have basically redone
> ohci1394_earlyinit as a sub-driver off the new stack (uses same
> constants, etc. - similar to the way the USB debug earlyinit was done).
> My eventual goal is to revive a kernel-mode debugger on firewire.
> 
> The current status of this is that I have a working earlyprintk console
> on firewire with a test jig (ala firescope but for the *new* stack)
> running on the remote. Here's what it does so far:
> 
> - Reserves early memory for packet queues (stable transfer of >4k
> packets)
> - Has config rom and self ID buffer so handles bus resets with *new*
> stack
> - Provides new "early1394" earlyprintk console
> - Remote console ids and connects to target via config rom descriptors
> 
> Still to do
> - Hookup interrupt handler for bus resets when safe-to-do-so
> - Design hand-off mechanism to *new* stack but preserve functionality
> - Add kgdb functionality
> - *client side* gdb-on-firewire driver
> 
> Is there any interest in this?

I thought about doing this, but currently has too many other things to
worry about.
I have two systems and firewire cable.

Unfortunately the new firewire stack is somewhat buggy.
(And that means crashes, oopses, corruptions...)

(At least all my attempts to use it for networking failed, (and I don't
have any gadget firewire device to test against) , while old stack at
least works more or less reliably (athough its not bug free ether)).

This somewhat reduced my motivation to go forward, however, I will at
some point in the future if time permits study the spec to understand
how firewire works (and its not that simple, at least not as simple as
USB...) and try to contribute.

Best regards,
	Maxim Levitsky




