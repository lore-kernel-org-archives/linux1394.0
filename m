Subject: Re: New patch for libiec61883 (resources alloc + bug-fixing +
	cleaning)
From: Dan Dennedy <dan@dennedy.org>
In-Reply-To: <20040702221946.0cd72a5f.hugo@hugovil.com>
References: <20040702221946.0cd72a5f.hugo@hugovil.com>
Message-Id: <1088869586.1532.18.camel@arch.dennedy.org>
Mime-Version: 1.0
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Sat Jul  3 08:47:02 2004
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Hugo Villeneuve <hugo@hugovil.com>
Cc: linux1394-devel@lists.sourceforge.net

On Fri, 2004-07-02 at 22:19, Hugo Villeneuve wrote:
> Hi Dan,
> 
> 	I'm including a patch (and a new file). Here is the ChangeLog:

wow, that's a lot. give me some time to adequately review and test.

> -Added temporary workaround in iec61883_cmp_make_p2p() and iec61883_cmp_break_p2p() functions
>  because there seems to be no input plugs present with the current version of libraw1394, and
>  so we don't try to access them when the <to> argument node id is equal to that of the local
>  Linux machine.

There is code in libiec61883 to setup the local plugs, which I
appropriated from my cvs version of libavc1394 and which has worked
before for me. When I was working on my mpeg test program, I added the
calls, but something in there was causing segfault, and since that was
not the focus of my work at the time, I postponed the investigation.
Note, however, it is not necessarily just input plugs that we must
host--that all depends upon the direction of traffic.
I will work on this, and I will try to retain some sort of workaround in
this cmp function to fail gracefully when there are no local plugs.





