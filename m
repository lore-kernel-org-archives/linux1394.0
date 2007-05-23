Message-ID: <4654281D.5020402@s5r6.in-berlin.de>
Date: Wed, 23 May 2007 13:40:13 +0200
From: Stefan Richter <stefanr@s5r6.in-berlin.de>
MIME-Version: 1.0
Subject: Re: [Freebob-devel] Fwd: Re: [PATCH] Fix/add raw1394 CONFIG_COMPAT
	code
References: <200705222152.04471.dan@dennedy.org> <46540983.6020700@joow.be>
	<46540D62.5000303@s5r6.in-berlin.de> <46542414.3020703@joow.be>
In-Reply-To: <46542414.3020703@joow.be>
Content-Type: text/plain; charset=ISO-8859-1
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Pieter Palmers <pieterp@joow.be>
Cc: freebob-devel@lists.sf.net, linux1394-devel@lists.sourceforge.net, Dan Dennedy <dan@dennedy.org>

(adding Cc: linux1394-devel)

Pieter Palmers wrote:
> On second thought...
> 
> We (= FFADO) are probably the only project using this functionality. And
> since we haven't released any code yet, all people affected are those
> that use code from our bleeding edge SVN repo. So they inflict it on
> themselves :).
> 
> It would not be wise to stand in the way of a clean solution to this
> issue. So let's fix it properly in the kernel and we (FFADO) will deal
> with it. For us it comes down to saying: 'you need 2.6.22' instead of
> 'you need 2.6.21'. And the ubuntu people will probably backport this, as
> they did for the original change (that wasn't in vanilla 2.6.20 but is
> in ubuntu 2.6.20).

As I wrote in the other post ~simultaneously to yours, I'm already past
2nd thought and at my 3rd or 4th one. ;-)  The problem is, the compat
fixes like I enqueued them for Linus after 2.6.22-rc{1,2} obviously
aren't complete.  I am rapidly losing confidence in my plan to push
these patches in before 2.6.22(-final).

Rather I suggest we aim for
  - 32bit userland on 64bit kernel will be supported from Linux 2.6.23
    onwards,
  - the get-cycle-timer API/ABI as it is available right now in a
    released kernel and in pre-release libraw1394 + pre-release FFADO
    will remain 100% compatible.

(People who want 32bit libraw1394 on 64bit kernel earlier than 2.6.23
can e.g. take my patchkits.)
-- 
Stefan Richter
-=====-=-=== -=-= =-===
http://arcgraph.de/sr/



