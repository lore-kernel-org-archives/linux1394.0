From: Jody McIntyre <scjody@modernduck.com>
Subject: Re: [Freebob-devel] firmware version
Message-ID: <20050405173848.GU1111@conscoop.ottawa.on.ca>
References: <4250F87D.9060800@joow.be> <4250FCDE.8040607@joow.be>
Mime-Version: 1.0
In-Reply-To: <4250FCDE.8040607@joow.be>
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Tue Apr  5 10:39:38 2005
Content-Type: text/plain; charset=us-ascii
Content-Transfer-Encoding: 8bit
Content-Disposition: inline
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Pieter Palmers <pieterp@joow.be>
Cc: freebob-devel@lists.sourceforge.net, Linux1394-Devel <linux1394-devel@lists.sourceforge.net>

On Mon, Apr 04, 2005 at 10:37:50AM +0200, Pieter Palmers wrote:
> now with the test program attached

OK, so what's this program supposed to do?  For me, with 1273 or 1270:

$ ./test-freebob-iso -b 100 -i 10 -p 1024
Init ISO receive handler...
   other mode (BUFFER=100,PACKET_MAX=1024,IRQ=10)...
Start ISO receive...
Create CMP connection...
Connect failed, reverting to broadcast channel 63.
Running raw1394_loop_iterate()...
(hangs until killed)

Of course, I don't have a BeBob device :(  Can you reproduce the problem
with a simple program sending an ISO stream between two PCs?

Thanks,
Jody



