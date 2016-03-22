Date: Tue, 22 Mar 2016 15:27:41 +0100
From: Stefan Richter <stefanr@s5r6.in-berlin.de>
Subject: Re: [PATCH] firewire: nosy: Replace timeval with timespec64
Message-ID: <20160322152741.61eb2615@kant>
In-Reply-To: <3575481.G5vcZLmfxK@wuerfel>
References: <20160321055911.GA98166@localhost> <3432361.tg4OvfJSmN@wuerfel>
	<20160321211917.198f4f03@kant> <3575481.G5vcZLmfxK@wuerfel>
MIME-Version: 1.0
Content-Type: text/plain; charset=US-ASCII
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Arnd Bergmann <arnd@arndb.de>
Cc: y2038@lists.linaro.org, linux1394-devel@lists.sourceforge.net, Tina Ruchandani <ruchandani.tina@gmail.com>, linux-kernel@vger.kernel.org

On Mar 21 Arnd Bergmann wrote:
>>> On Sunday 20 March 2016 22:59:11 Tina Ruchandani wrote:  
>>>> 'struct timeval' uses a 32 bit field for its 'seconds' value which
>>>> will overflow in year 2038 and beyond. This patch replaces the use
>>>> of timeval in nosy.c with timespec64 which doesn't suffer from y2038
>>>> issue. The code is correct as is - since it is only using the
>>>> microseconds portion of timeval. However, this patch does the
>>>> replacement as part of a larger effort to remove all instances of
>>>> 'struct timeval' from the kernel (that would help identify cases
>>>> where the code is actually broken).
>>>> 
>>>> Signed-off-by: Tina Ruchandani <ruchandani.tina@gmail.com>
[...]
> Reviewed-by: Arnd Bergmann <arnd@arndb.de>

Committed to linux1394.git.
I will try to get this pulled upstream in the next few days.
-- 
Stefan Richter
-======----- --== =-==-
http://arcgraph.de/sr/



