Message-ID: <25881.64.6.108.100.1097254714.squirrel@www.dennedy.org>
Subject: Re: libiec61883 update
From: <dan@dennedy.org>
In-Reply-To: <20041007084837.6a623d44.hugo@hugovil.com>
References: <1093658780.8987.11.camel@localhost.localdomain>
        <20040924085304.0841987e.hvilleneuve@cvds.com>
        <17525.64.6.108.100.1096041410.squirrel@www.dennedy.org>
        <20040929001232.2faaf045.hugo@hugovil.com>
        <20041006004025.50067944.hugo@hugovil.com>
        <1097128768.3676.8.camel@localhost.localdomain>
        <20041007084837.6a623d44.hugo@hugovil.com>
MIME-Version: 1.0
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Fri Oct  8 10:05:37 2004
Content-Type: text/plain; charset=iso-8859-1
Content-Transfer-Encoding: 8bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: hugo@hugovil.com
Cc: linux1394-devel@lists.sourceforge.net

> I have a single application, linked with libiec61883, which creates the
> plugs, and so everything is in a single process. Where can we find more
> information about ARM usage? I cannot find any documentation for
> libraw1394 ARM, apart from some code examples, which are not very
> useful to answer those questions.

afaik no docs, just the examples at:
http://www.ict.tuwien.ac.at/ieee1394/opensource.html

> If the plug host needs to be a separate application, then how do we
> proceed? For example, do my audio player (that wants to use libiec61883
> to do the streaming) need to create a separate process to host the
> plugs? If it is the case, I don't like that idea too much :)

would it be acceptable for your app to fork/exec a plug host executable?

It will take a fair amount of analysis to undercover what is going on
here, but essentially, in a single process, a synchronous call is used to
do a 1394-async read back to ourselves, which serves requests on callback
within raw1394_loop_iterate(). So there is a natural contention,
concurrency problem there. It might be resolvable by using
raw1394_start_read() instead of raw1394_read() and establishing a tag
handler to receive the response. Alternatively, in libiec61883/plug.c, we
can just see if the read request is to ourselves, and just go directly
instead of thru 1394. I think I prefer the latter.





