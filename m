Message-ID: <49D3CE43.70407@blonos.com>
Date: Wed, 01 Apr 2009 16:27:47 -0400
From: Peter McCormick <pete@blonos.com>
MIME-Version: 1.0
Subject: Snoop of all locally-bound OHCI traffic
Content-Type: text/plain; charset=ISO-8859-1; format=flowed
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: linux1394-devel@lists.sourceforge.net

Hello all,

Is it possible with either ieee1394 or the newer Juju stack to receive 
notification of all incoming Firewire traffic (addressed to the local 
node, of course)? For example, instead of registering an address range 
of interest via libraw1394, to instead receive all incoming async 
traffic. Is this something that is exposed to userspace even?

I am aware that the OHCI spec dictates that there is to be no snoop mode 
like there is on PCILynx hardware, and my purpose is not to attempt to 
duplicate a tool like nosy-dump, but rather to relay firewire traffic 
into a VM guest.

Many thanks!!

Cheers,
Peter



