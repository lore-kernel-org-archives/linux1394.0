Date: Sat, 27 Jan 2007 05:06:47 -0800
From: Kenneth Porter <shiva@sewingwitch.com>
Subject: Hardware: building a Flash memory sbp2 slave
Message-ID: <A0A45A7B60B181B375F2E596@[10.170.7.6]>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii; format=flowed
Content-Transfer-Encoding: 7bit
Content-Disposition: inline
List-Id: <linux1394-devel.lists.sourceforge.net>
To: linux1394-devel <linux1394-devel@lists.sourceforge.net>

I'm hoping the members of this list can point me to a source of information 
for my task:

I have a space-constrained hardware system that connects several UTP5-based 
Firewire devices on a backplane. (The devices are available with a header 
connector instead of RJ45's so I can just plug them into matching 
receptacles on my backplane that tie the equivalent transmit and receive 
pairs together between devices, and provides an RJ45 at the end of the 
chain.) My host talks to the system with a FHWN-PCI01 card (the only one 
I've found with UTP5 support, which I need for electrical isolation).

I want to add a Flash memory module to the system (to store information 
about the hardware), and I'd like to put it on the backplane. My current 
plan is to use one of the new Firewire thumbdrives from Kanguru together 
with a conventional UTP5 "repeater", but this is fairly bulky. I'd rather 
just put all the chips on my backplane.

I'm wondering what kind of development effort I'm looking at to accomplish 
this. Am I looking at firmware development? Or is it enough to string the 
right set of chips together? For example, is there a chip vendor that 
provides a reference design on which the Kanguru is based, such that I just 
need to add the TI chips for the repeater?

When I first started thinking about this, it struck me that it might be 
possible to use a tiny Linux chip running sbp2 as a slave, and a suitable 
Firewire chipset. But I suspect that Linux would be overkill and a simpler 
solution is available. But this option might be better if I want to use 
other compact memory package styles, like CF or SD.



