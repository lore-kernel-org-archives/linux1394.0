Message-ID: <3F6199AC.8050203@ict.tuwien.ac.at>
From: Manfred Weihs <weihs@ict.tuwien.ac.at>
MIME-Version: 1.0
Subject: Re: [PATCH] missing vmalloc in raw1394.c
References: <20030910075229.GA12225@suse.de> <3F60E89B.4020507@ict.tuwien.ac.at> <20030912083025.GA28762@suse.de>
In-Reply-To: <20030912083025.GA28762@suse.de>
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Fri Sep 12 03:23:03 2003
Content-Type: text/plain; charset=us-ascii; format=flowed
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: linux1394-devel@lists.sourceforge.net

Olaf Hering wrote:
>  On Thu, Sep 11, Manfred Weihs wrote:
>>What version of gcc are you using or do you have any idea, why your 
>>compiler makes a problem, whereas I can compile it without any warning?
> 
> 
> ppc64 has vmalloc() unresolved.

OK. I commited your patch.

Manfred




