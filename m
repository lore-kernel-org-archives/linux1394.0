From: Jonathan Woithe <jwoithe@localhost>
Message-Id: <200604110159.k3B1xV00031659@auster.physics.adelaide.edu.au>
Subject: libraw1394: handling incoming write requests?
MIME-Version: 1.0
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Mon Apr 10 18:56:02 2006
Content-Type: text/plain; charset=us-ascii
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: linux1394-devel@lists.sourceforge.net
Cc: Jonathan Woithe <jwoithe@localhost>

Hi

I am currently working on user-space software to control a firewire device
and possibly will have the need to handle incoming async quadlet write
requests from remote nodes (although this is yet to be confirmed).  Is it
possible to do this using libraw1394 and if so, how?  From my reading the
libraw1394 docs appear to suggest that it can't be done.

Regards
  jonathan



