Subject: Re: transaction retry
From: Mark Knecht <markknecht@comcast.net>
In-Reply-To: <200402150215.i1F2Ex37027528@einhorn.in-berlin.de>
References: <200402150215.i1F2Ex37027528@einhorn.in-berlin.de>
Message-Id: <1076861000.1801.8.camel@Wizard.knechthome.com>
Mime-Version: 1.0
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Sun Feb 15 08:07:01 2004
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Stefan Richter <stefanr@s5r6.in-berlin.de>
Cc: Linux-1394-X-Dev <linux1394-devel@lists.sourceforge.net>

On Sat, 2004-02-14 at 18:17, Stefan Richter wrote:
> I am just beginning to learn how IEEE 1394 and the Linux 1394
> drivers work. Questions arise quicker still than I catch up with
> reading and understanding. Here are two:
> 
> Transactions should be retried, depending on situation, /a/ by
> hardware, /b/ by the transaction software layer (i.e. the mid
> level driver), or /c/ by the application software layer (i.e.
> nodemgr, high level drivers, or userspace) AFAIK.

Never by the hardware, if you use the 1394-1995/2000 specs for the
definition of the 'hardware'. A transaction is 'complete', no matter
what the 'results' of the transaction are, if the initiator receives
certain ACK codes, or receives *any* response packet.


> 
> About /b/: Don't we have any "retry state machine" in the mid
> level? Wouldn't we need one?

I've wondered this myself.

> 
> I wondered about /c/ and the sbp2 driver in another posting.
> Thanks for your time,

Retries certainly can be done at the application level, but there's not
usually a good way for applications to know why a transaction 'failed'.
Why should an app retry a transaction to a device that's been removed
from the bus, vs. retrying due to an ACK_TARDY.

I think most of the time the retry should be in the mid-level of the
stack somewhere. I look forward to other folks POVs.

- Mark




