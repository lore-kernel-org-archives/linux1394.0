Message-ID: <48957E76.1060508@s5r6.in-berlin.de>
Date: Sun, 03 Aug 2008 11:46:30 +0200
From: Stefan Richter <stefanr@s5r6.in-berlin.de>
MIME-Version: 1.0
Subject: Re: [PATCH] firewire: Include iso timestamp in
	headers	when	header_size > 4
References: <1216794220.18969.14.camel@pisces.mit.edu>	
	<4894AA36.1090505@s5r6.in-berlin.de>
	<1217734960.1658.15.camel@pisces.mit.edu>
In-Reply-To: <1217734960.1658.15.camel@pisces.mit.edu>
Content-Type: text/plain; charset=ISO-8859-1; format=flowed
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: David Moore <dcm@MIT.EDU>
Cc: linux1394-devel@lists.sourceforge.net

David Moore wrote:
[cdev ABI version increment]
> I'm currently working on the patch for buffer concatenation support in
> packet-per-buffer mode.  [...]  I'd like to get this patch into the
> same version bump.

Would be good to address other ABI feature requests in the same release 
(...before yesterday...), i.e.
   - iso resource (de-, re-)allocation,
   - broadcast write transactions,
   - anything else I forgot?
I would like to help out with those, but alas I currently don't have 
much spare time to spend on driver work.
-- 
Stefan Richter
-=====-==--- =--- ---==
http://arcgraph.de/sr/



