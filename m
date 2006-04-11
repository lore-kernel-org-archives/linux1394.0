From: Jonathan Woithe <jwoithe@localhost>
Message-Id: <200604120212.k3C2CGJQ005495@auster.physics.adelaide.edu.au>
Subject: Re: libraw1394: handling incoming write requests?
In-Reply-To: <200604111815.55659.dan@dennedy.org> from "Dan Dennedy" at Apr 11, 2006 06:15:55 PM
MIME-Version: 1.0
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Tue Apr 11 19:09:01 2006
Content-Type: text/plain; charset=us-ascii
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Dan Dennedy <dan@dennedy.org>
Cc: linux1394-devel@lists.sourceforge.net, Jonathan Woithe <jwoithe@localhost>

Dan

> On Monday 10 April 2006 6:59 pm, Jonathan Woithe wrote:
> > I am currently working on user-space software to control a firewire device
> > and possibly will have the need to handle incoming async quadlet write
> > requests from remote nodes ...
>
> You can use the libraw1394 ARM (Address Range Mapping) feature. A good example 
> of how to use it can be found in libiec61883/src/plug.c. See the latter half 
> under the comment header "Local host plugs implementation."

Excellent - thanks for the reference.  Most helpful.

jonathan




