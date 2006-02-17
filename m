Message-ID: <B24387D33D980A478A2BE113479D3D4644D3A8@SERVER-FILE-4>
From: Hanel Matthias <mhaenel@baumeroptronic.de>
Subject: RE: firewire driver development
MIME-Version: 1.0
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Fri Feb 17 02:13:06 2006
Content-Type: text/plain;
	charset="koi8-r"
Content-Transfer-Encoding: 8bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: 'Rumjantsev Egor' <rumjantsev@papillon.ru>
Cc: linux1394-devel@lists.sourceforge.net

Hi Egor,
  
> Unfortunately  i  used not  really correct term  when i've told about 
> DMA transfer i meant in my mind exactly asynchronous transfer of data. 
> And as i understand my system crashed at the moment of beginning of 
> transfer.  That thing  isn't clear for me. I wrote all necessary 
> handlers and did all necessary calls of functions. I switch on the 
> output of debug messages IEEE1394 subsystem in kernel but unfortunately  
> no one messages wasn't appeared in the moment of beginning of transfer 
> as my system was crashed. Is there any possibility to transfer more than 
> 4KB of data in async transfer mode ?

Unfortunately not, asynchrnous transfer is restricted to 2K. You can
transfer 
more but that's probably luck if you succeed. It "only" depends on your CPU.
In 
order to make your system stable with asnychronous transfer you'll have to 
restrict it to 2K.

> I haven't had possibility to change firmware in my hardware device.
If the devices block size is higher than 2K it does not behave IEEE1394a
conform.
In IEEE1394b you can transmit 4K.

> We tried  to use  libraw1394 library and  we can transfer such amount of
data 
> (about 2 MB video data) and i thing 
> that in my driver without libraw1394 and raw1394 there is such 
> possibility. 

Actually, we do something pretty similar without much problems with the
raw1394
driver. Probably, you are interessted in some of our kernel patches that can
be found
in the list archives:
http://marc.theaimsgroup.com/?l=linux1394-devel

> The most thing interesting me  that how can i trace the 
> transfer process - may be i wrote something not correctly but as my 
> system crashed in the moment of transfer i couldn't find out what the 
> reason of crash.
Here you will need some kind of remote debugging tools. Actually, I use a
serial 
RS232 cable to debug the kernel.

regards
Matthias



