Subject: Re: Problems building current drivers.
From: Dan Dennedy <dan@dennedy.org>
In-Reply-To: <20030111084209.70ce88ee.james@tappin.me.uk>
References: <20030110215936.1283f22c.james@tappin.me.uk>
	 <1042240860.701.1170.camel@kino.dennedy.org>
	 <20030111074822.43a09543.james@tappin.me.uk>
	 <20030111084209.70ce88ee.james@tappin.me.uk>
Message-Id: <1042315399.13530.53.camel@kino.dennedy.org>
Mime-Version: 1.0
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Sat Jan 11 12:15:07 2003
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: James Tappin <james@tappin.me.uk>
Cc: linux1394-user <linux1394-user@lists.sourceforge.net>, Linux1394dev <linux1394-devel@lists.sourceforge.net>

On Sat, 2003-01-11 at 03:42, James Tappin wrote:

> I was able to build with only
> the low-latency installed. However the dv1394 module had several
> unresolved references to dma routines. 

I just did a test and ran into it too. I forgot to export those symbols,
sorry! I just committed the fix to the linux-2.4 branch.






