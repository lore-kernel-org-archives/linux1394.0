Message-ID: <43F57989.9040805@papillon.ru>
From: Rumjantsev Egor <rumjantsev@papillon.ru>
MIME-Version: 1.0
Subject: Re: firewire driver development
References: <43E9F260.808@papillon.ru> <43EA5340.5070901@s5r6.in-berlin.de> <43F32C76.2050209@papillon.ru> <43F3630F.5020206@s5r6.in-berlin.de>
In-Reply-To: <43F3630F.5020206@s5r6.in-berlin.de>
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Thu Feb 16 23:28:03 2006
Content-Type: text/plain; charset=KOI8-R; format=flowed
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: linux1394-devel@lists.sourceforge.net

Hi.
Please help me to find what i do wrong in data transfer process via 
FireWire bus.
I did all necessary calls of functions for register my driver, address 
range and wrote all AR handlers. After that i exchanged some fcp data 
packets with my hardware. All worked fine. In this packets i informed my 
device about allocated address range, size of amount data which i need 
etc. After this commands my device had to send some data to PC via DMA. 
But as soon as i told my device to send data kernel was crashed.
So i have some questions:
Is there limitation on amount of data which transferred  via FireWire 
bus for one moment. I mean that ohci1394 driver has its own buffers for 
DMA transfer in dma_rcv_ctx and what happen if this buffers overflow? 
It's possible because the amount of the data which my device sent  was 
big enough  -  about 2 MBytes. May be i should split my data transfer 
and try to send much less amount of data?
What happen if my device try so send data in address range not allocated 
in my driver ?

-- 
Egor Rumjantsev




