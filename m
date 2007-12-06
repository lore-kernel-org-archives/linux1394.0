Message-ID: <47585BF2.9060608@s5r6.in-berlin.de>
Date: Thu, 06 Dec 2007 21:30:42 +0100
From: Stefan Richter <stefanr@s5r6.in-berlin.de>
MIME-Version: 1.0
Subject: Re: bandwidth (de-)allocation in driver ?
References: <20071206112820.GA15057@ingate.macqel>	
	<1196960109.28500.18.camel@pisces.mit.edu>	
	<475841BB.3040201@s5r6.in-berlin.de>	
	<1196968331.18606.23.camel@aries.csail.mit.edu>	
	<47585204.2040002@s5r6.in-berlin.de>
	<1196972365.19630.2.camel@aries.csail.mit.edu>
In-Reply-To: <1196972365.19630.2.camel@aries.csail.mit.edu>
Content-Type: text/plain; charset=ISO-8859-1
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: David Moore <dcm@MIT.EDU>
Cc: linux1394-devel@lists.sourceforge.net, Philippe De Muyter <phdm@localhost>

David Moore wrote:
> On Thu, 2007-12-06 at 20:48 +0100, Stefan Richter wrote:
>> If the app really doesn't want the automatic deallocation, it could do
>> it the plain way by accessing the IRM registers on its own.
> 
> Accessing the IRM directly is currently difficult in Juju because of
> permissions.  For example, the IRM might be /dev/fw0 which may be
> writable only by root.  An IIDC camera might be /dev/fw1 and the user
> might have permissions to it (I think Fedora does it this way now).  We
> want to allow IRM allocation by the user on behalf of /dev/fw1 even
> if /dev/fw0 can only be opened by root.

You are right.  --- Hmm, wait a minute, what about other bus manager
registers, notably the topology map?  :-(
-- 
Stefan Richter
-=====-=-=== ==-- --==-
http://arcgraph.de/sr/



