From: Parag Warudkar <kernel-stuff@comcast.net>
Subject: Re: [PATCH] ohci1394: dma_pool_destroy while in_atomic() && irqs_disabled()
References: <41FD498C.9000708@comcast.net> <1108180477.30605.7.camel@localhost.localdomain> <1108740772.4588.3.camel@kino.dennedy.org>
In-Reply-To: <1108740772.4588.3.camel@kino.dennedy.org>
MIME-Version: 1.0
Message-Id: <200502181042.47404.kernel-stuff@comcast.net>
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Fri Feb 18 07:43:54 2005
Content-Type: text/plain;
  charset="utf-8"
Content-Transfer-Encoding: 7bit
Content-Disposition: inline
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Dan Dennedy <dan@dennedy.org>
Cc: Jody McIntyre <scjody@modernduck.com>, Andrew Morton <akpm@osdl.org>, linux-kernel@vger.kernel.org, Linux1394-Devel <linux1394-devel@lists.sourceforge.net>

On Friday 18 February 2005 10:32 am, Dan Dennedy wrote:
> I have tested the patches (including for allocation), and it is working
> great, but should I only commit for now the deallocation patch? Hmm..
> which is worse the debug or the 200K waste?
Thanks for following it up.

IMHO, we should commit both patches for now since we don't have an alternative 
solution yet. 

Jody - Is the 200K waste for sure or do you want me to verify it by some 
means? ( Reason I am asking is firstly, Dave Brownell was quite sure it 
wasn't that costly and secondly, I am hoping it isn't.. ;)

Parag



