Message-ID: <3F677A8E.6050102@ict.tuwien.ac.at>
From: Manfred Weihs <weihs@ict.tuwien.ac.at>
MIME-Version: 1.0
Subject: Re: state of arm_[gs]et_buf() and iso recv mode patches ?
References: <15398.1063606302@www29.gmx.net>
In-Reply-To: <15398.1063606302@www29.gmx.net>
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Tue Sep 16 14:06:03 2003
Content-Type: text/plain; charset=us-ascii; format=flowed
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
Cc: linux1394-devel@lists.sourceforge.net

a.neundorf-work@gmx.net wrote:
> Hi, 
>  
> what's the state of the patches of Alxander Unrau (raw1394_arm_set_buf() and
> 
> raw1394_arm_get_buf()), for setting/getting the contents on an arm-mapped 
> memory area ? As far as I remember there was consensus that they should be 
> committed into svn. Will it happen ? 

IIRC there was a patch containing two parts: The set/get_buf functions 
and some mmap code. I think there was consensus to include the first 
part, but not yet for the second (more invasive) part. But nobody 
submitted a separate patch containing only the first part. Furthermore 
IIRC the patch introduced ioctls (instead of write system calls) for the 
get/set function, which does not fit well into the architecture of 
libraw1394.

> How is the work with the two iso receive modes going ? (OHCI 
> packet-per-buffer vs. BUFFER_FILL).  I think there was a mail that there is
> no 
> equivalent for lynx cards.

For pcilynx cards we only could simulate this in software.

Manfred




