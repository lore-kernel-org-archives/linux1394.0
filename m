Message-ID: <3FD78FFF.9070200@gmx.de>
From: Matthias Wenzel <maZZoo@gmx.de>
MIME-Version: 1.0
Subject: Re: /dev/raw1394 documentation
References: <3FD4DAF6.7010809@gmx.de> <20031208221950.GN586@phunnypharm.org>
In-Reply-To: <20031208221950.GN586@phunnypharm.org>
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Wed Dec 10 13:44:02 2003
Content-Type: text/plain; charset=us-ascii; format=flowed
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: linux1394-devel@lists.sourceforge.net

Ben Collins wrote:
> On Mon, Dec 08, 2003 at 09:11:34PM +0100, Matthias Wenzel wrote:
> 
>>Is there any furter documentation on handling /dev/raw1394 ? And yes I 
>>mean /dev/raw1394, not libraw1394.
>>Is there some example code (besides libraw1394) that uses /dev/raw1394 ?
>>Explanations of ioctls or alike?
> 
> There are docs on linux1394.org, and as always there's the raw1394
> driver itself.

I couldn't find any /dev/raw1394 docs on linux1394.org - always willing 
to provide some docs once I'm there. Did I not look close enough?

libraw1394 doesn't call any ioctl() !? All I can see is R/W of struct 
raw1394_request .
Who ever handled the ioctl in /usr/src/linux/drivers/ieee1394/raw1394.c ?
What's the use of those?

Using 2.6.X BTW.

Thanks,

Matthias




