From: Hugo Villeneuve <hugo@hugovil.com>
Subject: Re: libiec61883 update
In-reply-to: <25881.64.6.108.100.1097254714.squirrel@www.dennedy.org>
Message-id: <20041017124151.1d30f4d4.hugo@hugovil.com>
MIME-version: 1.0
References: <1093658780.8987.11.camel@localhost.localdomain>
 <20040924085304.0841987e.hvilleneuve@cvds.com>
 <17525.64.6.108.100.1096041410.squirrel@www.dennedy.org>
 <20040929001232.2faaf045.hugo@hugovil.com>
 <20041006004025.50067944.hugo@hugovil.com>
 <1097128768.3676.8.camel@localhost.localdomain>
 <20041007084837.6a623d44.hugo@hugovil.com>
 <25881.64.6.108.100.1097254714.squirrel@www.dennedy.org>
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Sun Oct 17 09:43:05 2004
Content-type: text/plain; charset="US-ASCII"
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: linux1394-devel@lists.sourceforge.net
Cc: dan@dennedy.org

> > If the plug host needs to be a separate application, then how do we
> > proceed? For example, do my audio player (that wants to use libiec61883
> > to do the streaming) need to create a separate process to host the
> > plugs? If it is the case, I don't like that idea too much :)
> 
> would it be acceptable for your app to fork/exec a plug host executable?
> 
> It will take a fair amount of analysis to undercover what is going on
> here, but essentially, in a single process, a synchronous call is used to
> do a 1394-async read back to ourselves, which serves requests on callback
> within raw1394_loop_iterate(). So there is a natural contention,
> concurrency problem there. It might be resolvable by using
> raw1394_start_read() instead of raw1394_read() and establishing a tag
> handler to receive the response. Alternatively, in libiec61883/plug.c, we
> can just see if the read request is to ourselves, and just go directly
> instead of thru 1394. I think I prefer the latter.

Hi Dan,
  I finally decided to write a small daemon program to host the plugs. So far, everything seems to be working fine with it, although I did not ran extensive tests (but it works well with two different types of FireWire audio devices). If anyone is interested in testing/using it, here is the project page for it:

      http://www.hugovil.com/en/fwplugd/

  So, what remains to be done to prepare the first release of libiec61883?

  Hugo.


-- 
------------------
 Hugo Villeneuve

 hugo@hugovil.com
 www.hugovil.com
------------------



