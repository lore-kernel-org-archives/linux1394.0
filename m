Message-ID: <3FAABFEB.5070704@ict.tuwien.ac.at>
From: Manfred Weihs <weihs@ict.tuwien.ac.at>
MIME-Version: 1.0
Subject: Re: [PATCH] brand new raw1394_arm_set/get_buf()
References: <7762.1067949635@www20.gmx.net>
In-Reply-To: <7762.1067949635@www20.gmx.net>
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Thu Nov  6 13:42:03 2003
Content-Type: text/plain; charset=us-ascii; format=flowed
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: linux1394-devel@lists.sourceforge.net

Alexander Neundorf wrote:
> It has been reworked by Manfred Weihs, the famous author of the original  
> arm-support in the linux firewire drivers !  

:-)

> I use this code since several months without problems, so it would be nice
> if  
> somebody could apply the patches (probably except the one for the 2.4  
> branch).  

OK. If nobody complains, I will commit the driver part to trunk next 
weekend.

The libraw patch should then of course also be commited. But I have only 
write access to the driver repository, not to libraw1394.
Therefore: Ben, could you either extend my commit right to libraw1394 or 
commit the libraw1394 patch once the driver part is commited.

Manfred




