From: Arne Caspari <arnem@informatik.uni-bremen.de>
Subject: Various IEEE1394 hangs
Message-ID: <20040927081104.GA22677@localhost>
Mime-Version: 1.0
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Mon Sep 27 01:18:00 2004
Content-Type: text/plain; charset=us-ascii
Content-Transfer-Encoding: 8bit
Content-Disposition: inline
List-Id: <linux1394-devel.lists.sourceforge.net>
To: linux1394 devel <linux1394-devel@lists.sourceforge.net>

Hi all!

I am having trouble with various locks/hangs in the IEEE1394 subsystem. 

The first one affects the "video1394" module: Sometimes VIDEO1394_IOC_WAIT_BUFFER never returns even if the iso context is still running. 
Apparently the waiting thread will not always woken up correctly. Looking at video1394.c, I found the following statements in the 
VIDIO1394_IOC_WAIT_BUFFER handler: 
 
 1056 #if 1
 1057                         while(d->buffer_status[v.buffer]!=
 1058                               VIDEO1394_BUFFER_READY) {
 1059                                 spin_unlock_irqrestore(&d->lock, flags);
 1060                                 interruptible_sleep_on(&d->waitq);
 1061                                 spin_lock_irqsave(&d->lock, flags);
 1062                                 if(signal_pending(current)) {
 1063                                         spin_unlock_irqrestore(&d->lock,flags);
 1064                                         return -EINTR;
 1065                                 }
 1066                         }
 1067 #else
 1068                         if (wait_event_interruptible(d->waitq, 
 1069                                                      d->buffer_status[v.buffer]
 1070                                                      == VIDEO1394_BUFFER_READY)
 1071                             == -ERESTARTSYS)
 1072                                 return -EINTR;
 1073 #endif

I changed the "#if 1" to "#if 0" and it looks like this fixed my problems. At least, I did not have any hangs since then. Could 
someone explain what is the difference between the both methods?




The second hang is more dramatic since it causes a complete kernel freeze. I see this with "raw1394" and have also seen the same 
behaviour with my video-2-1394 driver which directly uses the "hpsbp" interface. If I issue a read or write quadlet request and 
I interrupt the call while it waits for the response from the device, the whole OS freezes. 

Eg. if I call "raw1394_read(...)" and kill the application with "Ctrl-C" directly after this call, the system freezes. I tried to 
find something in the code but I am really stuck at this point ( I do not know where to start debugging this since I do not have a 
serial console - not even a serial port on my development machine to which I could hook up a debugger :-( ). 

If one of the developers would be willing to look into this, I could try to get you a device which just stops responding at a certain point. 
( This is if you are not able to reproduce it easily because your devices respons fast enough so it is hard to interrupt the syscall ). 




The third hang affects "eth1394" and propably others: I can not rmmod eth1394 anymore. "rmmod eth1394" blocks, even if the interface is 
unused. This is sad since it prevents the system to perform "suspend-to-disk". I did not have this problem with 2.6.5 kernel. I am currently 
using 2.6.7 but I saw another user on the 1394 list who had this with 2.6.8-1. 

Since I can not find any relevant changes in "eth1394.c" between 2.6.5 and 2.6.7, I guess the problem must be in the lower level drivers. 
Does anybody has an idea what could be wrong? 


Thanks, 

 -Arne

 



