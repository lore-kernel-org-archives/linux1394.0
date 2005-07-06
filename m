Subject: Re: [PATCH] output number of send/recv contexts
From: Dan Dennedy <dan@dennedy.org>
In-Reply-To: <20050707005842.GF28181@phunnypharm.org>
References: <b67e5e64ce71dd93433ff9688f384ce4@pocketinet.com>
	 <20050707005842.GF28181@phunnypharm.org>
Message-Id: <1120705864.29518.51.camel@kino.dennedy.org>
Mime-Version: 1.0
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Wed Jul  6 20:13:20 2005
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Ben Collins <bcollins@debian.org>
Cc: Travis Griggs <tgriggs@pocketinet.com>, Linux1394-Devel <linux1394-devel@lists.sourceforge.net>

On Wed, 2005-07-06 at 20:58 -0400, Ben Collins wrote:
> On Wed, Jul 06, 2005 at 05:38:05PM -0700, Travis Griggs wrote:
> > It would be really nice if the DEBUGMSG which indicates how many 
> > recieve/xmit contexts are available were not a DEBUGMSG, but standard. 
> > Patch below to change it.
> 
> How about putting this in one line of output. Don't want to clutter dmesg
> any more than we have to.
> 
Good idea, and I do think that info would be nice to more convenient.
The need just arose recently on the dc1394 list with someone trying to
use 5 cameras on one bus.





