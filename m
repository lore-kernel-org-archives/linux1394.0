Message-ID: <4422DD6B.5010807@joow.be>
From: Pieter Palmers <pieterp@joow.be>
MIME-Version: 1.0
Subject: list_del or list_del_init?
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Thu Mar 23 09:40:09 2006
Content-Type: text/plain; charset=ISO-8859-1; format=flowed
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Linux1394-Devel <linux1394-devel@lists.sourceforge.net>

According to the "linux device drivers" book, p297:
(/Linux Device Drivers 3d edition/, by Jonathan Corbet, 
http://lwn.net/Kernel/LDD3/)

"list_del(struct list_head *entry);
list_del_init(struct list_head *entry);
The given entry is removed from the list. If the entry might ever be 
reinserted
into another list, you should use list_del_init, which reinitializes the 
linked list
pointers."

therefore in raw1394.c __queue_complete_req(struct pending_request *req)

list_del(&req->list);

should become:
    list_del_init(&req->list);

because the item is added to a new list:
    list_add_tail(&req->list, &fi->req_complete);

Does remark this make sense?

Pieter



