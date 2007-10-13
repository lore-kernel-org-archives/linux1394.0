Mime-Version: 1.0 (Apple Message framework v752.2)
Message-Id: <FFB081ED-646B-489D-8836-FBA619A57E3E@gmail.com>
From: Karl Svec <karlsvec@gmail.com>
Subject: Bonding support for eth1394?
Date: Sat, 13 Oct 2007 00:41:45 -0500
Content-Type: text/plain; charset=US-ASCII; delsp=yes; format=flowed
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: linux1394-devel@lists.sourceforge.net

Hello linux1394 developers,

Forgive me for posting the same message on the list twice, but I  
forgot to fill in the subject field on the first one.

I'm trying to create a bonded network interface for an Xdmx setup out  
of a regular ethernet device (sungem) and a firewire ethernet  
(eth1394) device. However, ifenslave fails on the firewire device,  
and gives me the following output:

Master 'bond0' : Error : SIOCBONDENSLAVE failed : Operation not  
supported

I'm assuming that this error message means that bonding support is  
not implemented in the eth1394 driver. If this is the case, I'd like  
to request that bonding support be added to the eth1394 driver. Is  
this a reasonable request (i.e. is this something that was left out  
of the driver because it is difficult to do, or was it left out  
because nobody anticipated anyone using this feature)?

I'm happy to do any testing.

Thanks for your time,

Karl Svec



