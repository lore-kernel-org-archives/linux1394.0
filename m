Message-ID: <3EE4A9BE.3030800@keyww.com>
From: Travis Griggs <tgriggs@keyww.com>
MIME-Version: 1.0
Subject: Re: DMA to a specific address.
References: <3EE1074B.10605@cs.unc.edu> <20030606195423.A26957@morpheus> <3EE239B5.4070600@cs.unc.edu> <20030607164339.A28750@morpheus> <3EE3FF7D.6070906@cs.unc.edu>
In-Reply-To: <3EE3FF7D.6070906@cs.unc.edu>
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Mon Jun  9 08:38:10 2003
Content-Type: text/plain; charset=us-ascii; format=flowed
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
Cc: linux1394-devel@lists.sourceforge.net

Justin Hensley wrote:
> 
> Cool, thanks for the pointers.
> 
> I've bought a copy of  "Linux Device Drivers", and after I've read
> through that, I'll give adding DMA'ing to user specified addresses a go.

Justin,

When you start getting somewhere with this, I'd be more than willing to test for you. We do lots of isoc stuff, and having a zero copy implementation would probably shave a couple of cycles off.

-- 
Travis Griggs
Key Technology
One Man's Pink Plane is Another Man's Blue Plane




