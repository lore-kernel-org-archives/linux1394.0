MIME-Version: 1.0
Date: Mon, 7 Dec 2009 23:10:00 +0900
Message-ID: <2014bcab0912070610q440c28adraca3292a31a2da6e@mail.gmail.com>
Subject: BUG? a possible bug for the absence of memory barrier
From: =?UTF-8?B?7ZmN7IugIHNoaW4gaG9uZw==?= <hongshin@gmail.com>
Content-Type: text/plain; charset=ISO-8859-1
Content-Transfer-Encoding: 8bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: linux1394-devel@lists.sourceforge.net

Hi. I am reporting a type of suspected bugs
due the absence of proper memory barrier.

Please examine this issue of the possibility of occurring
error in real executions. This report is not from real errors
but from my code inspection so that it might be faulty.

We often allocate an object, initialize it,
and then link it to a data structure so that any thread can access the object.

For this pattern of programming, it seems to be necessary that
memory barrier should confirm that the initializations and the linking
to global data structures are not disordered by CPU or compilers.

For example, new_fragment() at drivers/ieee1394/eth1394.c of Linux 2.6.32
has the following code:

          976         new = kmalloc(sizeof(*new), GFP_ATOMIC);
          977         if (!new)
          978                 return -ENOMEM;
          979
          980         new->offset = offset;
          981         new->len = len;
          982
          983         list_add(&new->list, lh);

By compilers and CPU, 983 might be executed earlier than 980 or 981.
In that situation, if there is other concurrent thread which iterates
the list might read uninitialized value on the newly linked objects.

There are similar issues also at eth1394_new_code(), and new_partial_datagram()
at drivers/ieee1394/eth1394.c.

Please examine this issue and let me know your opinions.
Thank you.

Sincerely
Shin Hong



