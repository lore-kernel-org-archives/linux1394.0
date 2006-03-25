Message-ID: <442531E9.7020204@s5r6.in-berlin.de>
From: Stefan Richter <stefanr@s5r6.in-berlin.de>
MIME-Version: 1.0
Subject: Re: list_del or list_del_init?
References: <4422DD6B.5010807@joow.be>
In-Reply-To: <4422DD6B.5010807@joow.be>
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Sat Mar 25 04:07:01 2006
Content-Type: text/plain; charset=us-ascii; format=flowed
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Pieter Palmers <pieterp@joow.be>
Cc: Linux1394-Devel <linux1394-devel@lists.sourceforge.net>

Pieter Palmers wrote:
> According to the "linux device drivers" book, p297:
> (/Linux Device Drivers 3d edition/, by Jonathan Corbet, 
> http://lwn.net/Kernel/LDD3/)
> 
> "list_del(struct list_head *entry);
> list_del_init(struct list_head *entry);
> The given entry is removed from the list. If the entry might ever be 
> reinserted into another list, you should use list_del_init, which
> reinitializes the linked list pointers."

list_del and list_del_init actually do not differ that much. Unlike 
list_del, list_del_init not only removes the entry from a list, it also 
makes the removed entry appear like a new empty list. This allows to 
subsequently run list operations on the removed entry. list_del_init is 
also supposedly safe to run concurrently with list_empty_careful.

As far as I can see, there is no problem to add an entry to a list if 
the entry was previously removed from a list with list_del. Of course 
adding it to the list has to be protected from concurrent list 
operations since the list is in an undefined state during the addition.

> therefore in raw1394.c __queue_complete_req(struct pending_request *req)
> 
> list_del(&req->list);
> 
> should become:
>    list_del_init(&req->list);
> 
> because the item is added to a new list:
>    list_add_tail(&req->list, &fi->req_complete);
> 
> Does remark this make sense?

The current code is safe by virtue of fi->reqlists_lock. list_add_tail 
itself is unaffected by the invalid content of the entry that is to be 
added.
-- 
Stefan Richter
-=====-=-==- --== ==--=
http://arcgraph.de/sr/



