Message-ID: <3DE3EE09.9020206@ict.tuwien.ac.at>
From: Manfred Weihs <weihs@ict.tuwien.ac.at>
MIME-Version: 1.0
Subject: Re: selfid in bus reset behavior in ohci1394
References: <1038277151.19637.192.camel@kino.dennedy.org>
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Tue Nov 26 13:58:03 2002
Content-Type: text/plain; charset=us-ascii; format=flowed
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Dan Dennedy <dan@dennedy.org>
Cc: Linux1394dev <linux1394-devel@lists.sourceforge.net>

Dan Dennedy wrote:
> So, I did some debugging:
> In ohci1394.c:irq_handler()'s selfIDComplete event handler (line 1956) I
> moved the "selfid_not_valid" label from near the bottom up to just after
> the call to handle_selfid().
> 
> This seems to fix the problem for me with no apparant side effects, but
> I admit I don't know enough about the process and this code to fully
> understand the consequences. Can someone indicate if this a wrong move?

It is wrong, because you might call hpsb_selfid_complete with a wrong 
phyid argument.
It is a weird problem. I thought (at least that is my interpretation of 
table 5-18 of the ohci specification), that the iDValid flag is only 
cleared, when there is a new bus reset in progress.
I have no clue. Is it possible, that we miss a selfid complete interrupt 
for some reson?
Anyway, whatever the result will be, I think, we shall not add a sleep 
into the bus reset handler. There must be a better solution.

Manfred




