Message-ID: <40EED2D7.8010100@caldera.fr>
From: Frederic Soulier <fred@caldera.fr>
MIME-Version: 1.0
Subject: Re: Firewire RAW1394 arm_register/arm_unregister problem
References: <200407082259.i68MxXG1003344@einhorn.in-berlin.de>
In-Reply-To: <200407082259.i68MxXG1003344@einhorn.in-berlin.de>
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Fri Jul  9 10:17:03 2004
Content-Type: text/plain; charset=us-ascii; format=flowed
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: linux1394-devel@lists.sourceforge.net

Stefan Richter wrote:
> On  8 Jul, Frederic Soulier wrote:
> 
>>   We now have to run under MDK10 (formely it is a 2.6.3 kernel named 
>>2.6.3-7mdk).
> 
> 
> I guess Mdk runs 2.4 as well. Or get the very latest 2.6 kernel.

Hello,

   Impressive solution :)
   I've found the bug and since this concerns the "standard" kernel 
version of the MDK10.0, maybe I'm not alone with this problem :

   Since ARM registering/unregistering is now per host based, address 
ranges are associated to hosts and ARM unregistering is done only if it 
concerns the right host. BUT in the highlevel ARM registering function 
(hpsb_register_addrspace) the host is not saved.

   This (very very) simple patch fixes the problem :


diff -Naur drivers/ieee1394_orig/highlevel.c drivers/ieee1394/highlevel.c
--- drivers/ieee1394_orig/highlevel.c   2004-02-18 04:59:17.000000000 +0100
+++ drivers/ieee1394/highlevel.c        2004-07-09 17:15:01.000000000 +0200
@@ -336,6 +336,8 @@
          as->op = ops;
          as->start = start;
          as->end = end;
+       /* Fred */
+       as->host = host;


Kindest regards,

Frederic.

--
Frederic SOULIER

CALDERA GRAPHICS
Software for Imaging



