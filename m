Subject: Re: Bugfix for raw1394
From: Dan Dennedy <dan@dennedy.org>
In-Reply-To: <3DEE7423.7080901@ict.tuwien.ac.at>
References: <3DEE7423.7080901@ict.tuwien.ac.at>
Message-Id: <1039095365.5538.13.camel@kino.dennedy.org>
Mime-Version: 1.0
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Thu Dec  5 05:46:02 2002
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Manfred Weihs <weihs@ict.tuwien.ac.at>
Cc: Linux1394 devel <linux1394-devel@lists.sourceforge.net>

On Wed, 2002-12-04 at 16:31, Manfred Weihs wrote:
> I found a bug in raw1394.c. I found some situations, in which the driver 
> tried to free tlabels, that were never allocated. The attached patch 
> fixes that by assuring, that only in cases, where a tlabel allocation 
> happened, they will be freed.
> 

Thank you! I was looking for this exact problem because it started to
appear on arm_read()s from remote nodes. I could not find the real bug,
so I had simply changed hpsb_free_tlabel() to exit safely.





