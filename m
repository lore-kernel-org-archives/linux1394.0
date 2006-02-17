Message-ID: <43F609AC.2020003@s5r6.in-berlin.de>
From: Stefan Richter <stefanr@s5r6.in-berlin.de>
MIME-Version: 1.0
Subject: Re: firewire driver development
References: <B24387D33D980A478A2BE113479D3D4644D3A8@SERVER-FILE-4>
In-Reply-To: <B24387D33D980A478A2BE113479D3D4644D3A8@SERVER-FILE-4>
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Fri Feb 17 09:39:04 2006
Content-Type: text/plain; charset=us-ascii; format=flowed
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: linux1394-devel@lists.sourceforge.net
Cc: Hanel Matthias <mhaenel@baumeroptronic.de>, 'Rumjantsev Egor' <rumjantsev@papillon.ru>

Hanel Matthias wrote:
> Hi Egor,
...
>> And as i understand my system crashed at the moment of beginning of 
>> transfer.

A userspace implementation is easier to debug. (Of course a userspace 
implementation interacts with the kernelspace drivers, so the issue of 
limited debugging tools is not entirely solved by a userspace 
implementation.)

...
>> Is there any possibility to transfer more than 4KB of data in async
>> transfer mode ?
> 
> Unfortunately not, asynchrnous transfer is restricted to 2K. You can
> transfer more but that's probably luck if you succeed. It "only"
> depends on your CPU. In order to make your system stable with
> asnychronous transfer you'll have to restrict it to 2K.
> 
>> I haven't had possibility to change firmware in my hardware device.
> 
> If the devices block size is higher than 2K it does not behave IEEE1394a
> conform. In IEEE1394b you can transmit 4K.

Clarification: These limits are maximum payload per asynchronous 
transaction (i.e. payload of a block read response packet or of a block 
write request). It is not a matter of 1394a versus 1394b but a matter of 
the speed at which the packet is sent.

Moreover, hardware or software may impose further limits. E.g. many 
1394a CardBus adapters accept only 1024 kB asynchronous payload.

Another issue are limitations of the AR DMA programs. OHCI controllers 
run AR DMA in buffer fill mode. Linux' ohci1394 driver has a limitation 
of the contexts' buffers to one page size each. The page size may differ 
between host architectures. A whole packet including headers must fit 
into ohci1394's private context program buffer.
-- 
Stefan Richter
-=====-=-==- --=- =---=
http://arcgraph.de/sr/



