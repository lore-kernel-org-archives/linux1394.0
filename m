Subject: Re: [PATCH] nodemgr rmmod hang fix
From: Dan Dennedy <dan@dennedy.org>
In-Reply-To: <41BB46AC.3030400@informatik.uni-bremen.de>
References: <41BB46AC.3030400@informatik.uni-bremen.de>
Message-Id: <1102873704.13515.8.camel@kino.dennedy.org>
Mime-Version: 1.0
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Sun Dec 12 09:56:01 2004
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Arne Caspari <arnem@informatik.uni-bremen.de>
Cc: Linux1394-Devel <linux1394-devel@lists.sourceforge.net>, linux1394@modernduck.com

This is already included in one of the many patches I recently merged,
but thanks anyway. :-) 

On Sat, 2004-12-11 at 20:12 +0100, Arne Caspari wrote:
> Hi List,
> 
> This patch is a slightly more complete patch to the nodemgr than the 
> patch Jody McIntyre sent about a month ago.
> 
> Jody missed one situation where the serialize semaphore is not upped. I 
> think it should be save to apply.
> 
> /Arne
> 




