Message-ID: <40ED77CB.80809@caldera.fr>
From: Frederic Soulier <fred@caldera.fr>
MIME-Version: 1.0
Subject: Firewire RAW1394 arm_register/arm_unregister problem
References: <200406210125.23577.andre@eisenbach.com> <200406211806.36544.andre@eisenbach.com> <20040622032940.GB29346@phunnypharm.org> <200407080133.08567.andre@eisenbach.com>
In-Reply-To: <200407080133.08567.andre@eisenbach.com>
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Thu Jul  8 09:36:03 2004
Content-Type: text/plain; charset=us-ascii; format=flowed
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: linux1394-devel@lists.sourceforge.net

Hello there,

   We drive firewire wide format printers from a Linux box.
   These printers are driven through raw1394 layer and with a standard 
OHCI PCI board (module ohci1394).
   This used to work very well with Linux kernel 2.4.x and latest 
libraw1394.
   We now have to run under MDK10 (formely it is a 2.6.3 kernel named 
2.6.3-7mdk). Our application is able to print, but the raw1394 
arm_unregister function failed each time with at the end of the check 
loop (address is not found with errno set to EINVAL).

   This is quite annoying since the next arm_register function failed 
too with errno set to EALREADY (address range occupied by same range).

   So when our application exits, it is impossible to relaunch it preperly.

   Only a rmmod ohci1394 / modprobe ohci1394 fixes the problem.


Any idea ?

Thanks,

Best regards,



Frederic.



