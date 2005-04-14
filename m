Message-ID: <425E2112.500@informatik.uni-bremen.de>
From: Arne Caspari <arnem@informatik.uni-bremen.de>
MIME-Version: 1.0
Subject: Re: Bus analyzers
References: <CACAF0FC35E502AF789A8E03@[10.169.6.246]> <716FB80B-85CD-4346-A3CC-F9743178EBE8@mac.com> <4373D0035A6A2CB4CA196654@[10.169.6.246]>
In-Reply-To: <4373D0035A6A2CB4CA196654@[10.169.6.246]>
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Thu Apr 14 00:53:32 2005
Content-Type: text/plain; charset=ISO-8859-1; format=flowed
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Kenneth Porter <shiva@sewingwitch.com>
Cc: Linux 1394 Development <linux1394-devel@lists.sourceforge.net>

Kenneth Porter wrote:
> 
> Alas, it's an all-Windows shop I'm dealing with (and I'm pretty sure I'm 
> dealing with a MS driver bug). Kudos to Apple for once again being the 
> technology leader here.

If you are suspecting a driver bug and you have some knowledge of 
Windows WDM drivers, you might be able to get away with this:

http://www.osronline.com/article.cfm?article=199

It is an IRP tracker that monitors the communication between the WDM 
drivers. You can use it to monitor which requests the driver in question 
sends to the 1394 bus driver.

Which driver do you suspect?

  /Arne



