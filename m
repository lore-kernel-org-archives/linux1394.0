Subject: RE: how to keep the iso DMA controller awake?
From: Dan Dennedy <dan@dennedy.org>
In-Reply-To: <200502251902.j1PJ2io08015@netlx050.vf.utwente.nl>
References: <200502251902.j1PJ2io08015@netlx050.vf.utwente.nl>
Message-Id: <1109436175.898.6.camel@kino.dennedy.org>
Mime-Version: 1.0
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Sat Feb 26 08:51:35 2005
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Zhang Yuchen <y.zhang-4@student.utwente.nl>
Cc: Linux1394-Devel <linux1394-devel@lists.sourceforge.net>

On Fri, 2005-02-25 at 20:02 +0100, Zhang Yuchen wrote:
>  ok, this is a solution to keep the controller awake. BUT, it will generate
> interrupts at a high rate (at least once per 125us) in the receving side. Am
> I right?

Not necessarily. It all depends upon how the receiver's DMA controller
is programmed.

> BTW, how do you let the stream be continuing over periodes? Do you mean to
> link the end of the DMA buffer list to the head, so the controller will
> never reach the end of the "ring"? 

Sure, or whatever is supplying the data could supply "empty packets"
when nothing else is ready to be sent (e.g. on some buffer underflow
condition).





