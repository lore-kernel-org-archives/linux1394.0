Subject: OHCI1394 interrupt raising...
From: Danilo Reinhardt <Danilo.Reinhardt@de.bosch.com>
Message-Id: <1079624338.6930.6.camel@HI041570.hi.de.bosch.com>
Mime-Version: 1.0
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Thu Mar 18 07:40:01 2004
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: linux1394-devel@lists.sourceforge.net

Hi ,

i've played around with the ohci1394 module and has a question, maybe
somebody can give me a tip.

What i want is simple. Ive enabled debugging output of the ieee1394
stack and now want to see what interrupts are raised by the ohci card.
To see this there is a printk statement inside the ISR method of the
ohci1394 module.

I can send almost all ieee1394 packets to the bus using a sniffer from
dap (firespy800), but the problem is, ive got no interrupt. I mean there
are cycle start,cycle lost and transmit interrupts, but no response
receive or request receive interrupts... why? Can anybody tell what i
should send to get an int of this kind? Or does i understood the driver
the wrong way?

Bye and thanx for all help!

Bye Dan




