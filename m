Message-ID: <4756A477.1020903@s5r6.in-berlin.de>
Date: Wed, 05 Dec 2007 14:15:35 +0100
From: Stefan Richter <stefanr@s5r6.in-berlin.de>
MIME-Version: 1.0
Subject: Re: [patch 06/18] ieee1394: nopage
References: <20071205071547.701344000@nick.local0.net>
	<20071205071627.360419000@nick.local0.net>
	<4756A31C.5060405@s5r6.in-berlin.de>
In-Reply-To: <4756A31C.5060405@s5r6.in-berlin.de>
Content-Type: text/plain; charset=ISO-8859-1
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: npiggin@suse.de
Cc: krh@redhat.com, akpm@linux-foundation.org, linux1394-devel@lists.sourceforge.net, linux-kernel@vger.kernel.org

> npiggin@suse.de wrote:
>> @@ -275,7 +270,7 @@ int dma_region_mmap(struct dma_region *d
>>  	if (!dma->kvirt)
>>  		return -EINVAL;
>>  
>> -	/* must be page-aligned */
>> +	/* must be page-aligned (XXX: comment is wrong, we could allow pgoff) */
>>  	if (vma->vm_pgoff != 0)
>>  		return -EINVAL;
>>  
> 
> Are you sure that the comment is wrong?  Could it be that there are
> assumptions elsewhere which require page alignment?  (I should be able
> to answer that, but I'm not.)

PS:  Assumed the comment is wrong, is the code wrong then too?
-- 
Stefan Richter
-=====-=-=== ==-- --=-=
http://arcgraph.de/sr/



