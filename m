Subject: Re: [PATCH] lib/idr.c: Zero memory properly in idr_remove_all
From: David Moore <dcm@MIT.EDU>
In-Reply-To: <20090113144802.39dc4c23.akpm@linux-foundation.org>
References: <1231571060.3538.18.camel@localhost.localdomain>
	<49686465.70501@s5r6.in-berlin.de>
	<20090110011557.9d94e111.akpm@linux-foundation.org>
	<496872E0.9030007@s5r6.in-berlin.de>
	<1231773620.6365.21.camel@gaara.bos.redhat.com>
	<496B9FC7.3090108@colorfullife.com>
	<1231792712.6365.31.camel@gaara.bos.redhat.com>
	<496BAD1C.5060201@colorfullife.com>
	<20090113144802.39dc4c23.akpm@linux-foundation.org>
Date: Tue, 13 Jan 2009 18:51:37 -0800
Message-Id: <1231901497.9714.105.camel@localhost.localdomain>
Mime-Version: 1.0
Reply-To: dcm@acm.org
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Andrew Morton <akpm@linux-foundation.org>
Cc: Manfred Spraul <manfred@colorfullife.com>, krh@redhat.com, linux-kernel@vger.kernel.org, paulmck@us.ibm.com, stefanr@s5r6.in-berlin.de, linux1394-devel@lists.sourceforge.net, Nadia.Derbey@bull.net

On Tue, 2009-01-13 at 14:48 -0800, Andrew Morton wrote:
> None of this got us much closer to fixing the bug ;)
> 
> What do we think of just removing the constructor and using
> kmem_cache_zalloc()?
> 

Yes, I agree that using kmem_cache_zalloc would be a good solution.

-David




