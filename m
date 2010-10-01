Subject: Status of ohci1934_earlyinit?
From: Peter Hurley <phurley@charter.net>
Date: Fri, 01 Oct 2010 12:25:41 -0400
Message-ID: <1285950341.21917.42.camel@thor>
Mime-Version: 1.0
Content-Type: text/plain; charset="ISO-8859-1"
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Linux 1394 dev list <linux1394-devel@lists.sourceforge.net>

What is the status of development on ohci1394_earlyinit? Is there any
active development there? With the retirement of ohci1394 in the next
kernel release, where is that code going to go?

The reason for these questions is that I have basically redone
ohci1394_earlyinit as a sub-driver off the new stack (uses same
constants, etc. - similar to the way the USB debug earlyinit was done).
My eventual goal is to revive a kernel-mode debugger on firewire.

The current status of this is that I have a working earlyprintk console
on firewire with a test jig (ala firescope but for the *new* stack)
running on the remote. Here's what it does so far:

- Reserves early memory for packet queues (stable transfer of >4k
packets)
- Has config rom and self ID buffer so handles bus resets with *new*
stack
- Provides new "early1394" earlyprintk console
- Remote console ids and connects to target via config rom descriptors

Still to do
- Hookup interrupt handler for bus resets when safe-to-do-so
- Design hand-off mechanism to *new* stack but preserve functionality
- Add kgdb functionality
- *client side* gdb-on-firewire driver

Is there any interest in this?

Regards,
Peter Hurley






