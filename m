Message-ID: <41B0A01F.70301@s5r6.in-berlin.de>
From: Stefan Richter <stefanr@s5r6.in-berlin.de>
Reply-To: linux1394-devel@lists.sourceforge.net
MIME-Version: 1.0
Subject: Re: Root node trouble
References: <41B032E9.1080106@informatik.uni-bremen.de>
In-Reply-To: <41B032E9.1080106@informatik.uni-bremen.de>
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Fri Dec  3 09:22:00 2004
Content-Type: text/plain; charset=us-ascii
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: linux1394-devel@lists.sourceforge.net

Arne Caspari wrote:
> On my 2.6.9 kernel, It happens over and over that a dumb hub is becoming 
> the root node. This causes isochronous streams to fail. Does the "force 
> root" code not work anymore?

It should still work since the code has remained unchanged for quite
some time now. But much older drivers implemented something different
IIRC: In those times, you simply forced the local node to become root by
a module parameter. This parameter was removed, and a more compliant
behaviour implemented: If the local node is IRM (and only then!), it
checks whether the present root node is CMC. If not, it tries up to 5
times to become root itself. Such attempts are logged to syslog.

Maybe you have more IRM capable nodes in your network which do not
implement the check for CMC of the root node.

(Side note: The current IRM implementations had two flaws related to
management of the cycle master the last time I checked. It does not
check properly whether there is a Bus Manager and does not yield the
functionality in question to the BM. It also does not enable the cycle
master but relies on the CM to begin broadcasting cycle start packets on
its own. All of this is not compliant to the spec.)
-- 
Stefan Richter
-=====-=-=-- ==-- ---==
http://arcgraph.de/sr/



