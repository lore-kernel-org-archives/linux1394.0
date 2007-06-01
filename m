Message-ID: <465FCB0C.8010108@s5r6.in-berlin.de>
Date: Fri, 01 Jun 2007 09:30:20 +0200
From: Stefan Richter <stefanr@s5r6.in-berlin.de>
MIME-Version: 1.0
Subject: Re: Disabing cycle master on OHCI adapters
References: <200706010004.l5104aw4010048@turbo.physics.adelaide.edu.au>
	<465FC7A6.1030306@s5r6.in-berlin.de>
In-Reply-To: <465FC7A6.1030306@s5r6.in-berlin.de>
Content-Type: text/plain; charset=ISO-8859-1
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Jonathan Woithe <jwoithe@localhost>
Cc: krh@bitplanet.net, linux1394-devel@lists.sourceforge.net, pieterp@joow.be

PS:  I heard some audio devices are bus manager contenders.  There is a
_minimum_ waiting period of 125ms after bus reset before BM capable
nodes which weren't BM before bus reset ("challengers", as opposed to
the "incumbent manager") compete for BM role.  Somebody with such a
device should find out how much more than 125ms our BM implementation
should wait in order to let that audio device win the challenge.

I assume that the BM implementation in the audio device's firmware will
then make an optimum choice of the root node.
-- 
Stefan Richter
-=====-=-=== -==- ----=
http://arcgraph.de/sr/



