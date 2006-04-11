From: Dan Dennedy <dan@dennedy.org>
Subject: Re: libraw1394: handling incoming write requests?
References: <200604110159.k3B1xV00031659@auster.physics.adelaide.edu.au>
In-Reply-To: <200604110159.k3B1xV00031659@auster.physics.adelaide.edu.au>
MIME-Version: 1.0
Message-Id: <200604111815.55659.dan@dennedy.org>
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Tue Apr 11 18:17:02 2006
Content-Type: text/plain;
  charset="iso-8859-1"
Content-Transfer-Encoding: 7bit
Content-Disposition: inline
List-Id: <linux1394-devel.lists.sourceforge.net>
To: linux1394-devel@lists.sourceforge.net
Cc: Jonathan Woithe <jwoithe@localhost>

On Monday 10 April 2006 6:59 pm, Jonathan Woithe wrote:
> I am currently working on user-space software to control a firewire device
> and possibly will have the need to handle incoming async quadlet write
> requests from remote nodes (although this is yet to be confirmed).  Is it
> possible to do this using libraw1394 and if so, how?  From my reading the
> libraw1394 docs appear to suggest that it can't be done.

You can use the libraw1394 ARM (Address Range Mapping) feature. A good example 
of how to use it can be found in libiec61883/src/plug.c. See the latter half 
under the comment header "Local host plugs implementation."

The implementation uses lock rather than write, but you get the idea.

-- 
+-DRD-+



