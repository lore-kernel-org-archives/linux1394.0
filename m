From: Kenneth Porter <shiva@sewingwitch.com>
Subject: Re: Bus analyzers
Message-ID: <BCF121EB4A79A17503990A07@[10.169.6.246]>
In-Reply-To: <425E2112.500@informatik.uni-bremen.de>
References: <CACAF0FC35E502AF789A8E03@[10.169.6.246]>
 <716FB80B-85CD-4346-A3CC-F9743178EBE8@mac.com>
 <4373D0035A6A2CB4CA196654@[10.169.6.246]>
 <425E2112.500@informatik.uni-bremen.de>
MIME-Version: 1.0
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Thu Apr 14 01:11:02 2005
Content-Type: text/plain; charset=us-ascii; format=flowed
Content-Transfer-Encoding: 7bit
Content-Disposition: inline
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Linux 1394 Development <linux1394-devel@lists.sourceforge.net>

--On Thursday, April 14, 2005 9:51 AM +0200 Arne Caspari 
<arnem@informatik.uni-bremen.de> wrote:

> If you are suspecting a driver bug and you have some knowledge of Windows
> WDM drivers, you might be able to get away with this:
>
> http://www.osronline.com/article.cfm?article=199
>
> It is an IRP tracker that monitors the communication between the WDM
> drivers. You can use it to monitor which requests the driver in question
> sends to the 1394 bus driver.

Thanks, that looks useful.

> Which driver do you suspect?

I'm getting timeouts from losing events and assuming it's in the MS part of 
the 1394 stack, before it reaches a Thesycon client driver on top of that. 
The miniport driver is for the TI OHCI interface.



