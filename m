Message-ID: <3F4CFF5E.7060107@ict.tuwien.ac.at>
From: Manfred Weihs <weihs@ict.tuwien.ac.at>
MIME-Version: 1.0
Subject: Re: libraw1394: inconsistent data types
References: <3F4A2636.4040200@ict.tuwien.ac.at>	<14336.1061878006@www47.gmx.net> <20030827195430.1d61d560.unrau@papillon.ru>
In-Reply-To: <20030827195430.1d61d560.unrau@papillon.ru>
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Wed Aug 27 12:53:28 2003
Content-Type: text/plain; charset=us-ascii; format=flowed
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: linux1394-devel@lists.sourceforge.net

Unrau Alexander wrote:
> In current version raw1394/libraw1394 at data transfer from the 1394-device
> to Linux-programm through ARM-buffer (asinchronous write transaction)
> the data are copied 3 times.
>  - First time the data are copied from the receiving buffer (DMA) to ARM-buffer
>    when the packet from 1394-bus is received.
>  - Second time the data are copied from ARM-buffer to libraw1394-buffer when
>    read() is called from raw1394_loop_iterate().
>  - Third time the application should copy the data from libraw1394-buffer to
>    the another buffer in the overloaded arm_tag_handler().

The third copy depends on the application. Applications might process 
the data within the handler and throw it away afterwards. But I agree, 
that other applications might store the packet data somewhere.

> At first I have written raw1394_arm_set_buf/raw1394_arm_get_buf functions.
> raw1394_arm_set_buf/raw1394_arm_get_buf allow to avoid the third copying and
> often context switchings User to Kernel and back.

It seems I misinterpreted the purpose. I thought the main purpose was to 
put a new image into a mapped area, maybe one mapped read-only. In that 
case such function would be the only way to change the content of the 
area (besides unmapping and mapping newly).

Does the copying really impose that serious performance problems? How 
much did your performance improve after applying your patches? And what 
does your application do?

Manfred




