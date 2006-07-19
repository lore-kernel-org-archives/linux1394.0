Message-ID: <44BE20E3.8070503@s5r6.in-berlin.de>
Date: Wed, 19 Jul 2006 14:09:07 +0200
From: Stefan Richter <stefanr@s5r6.in-berlin.de>
MIME-Version: 1.0
Subject: Re: sbp2util_node_write_no_wait failed & ext3 with prop. fix
References: <200607190346.FAA22618@faui40p.informatik.uni-erlangen.de>
	<44BE1F22.9010502@s5r6.in-berlin.de>
In-Reply-To: <44BE1F22.9010502@s5r6.in-berlin.de>
Content-Type: text/plain; charset=us-ascii
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Toerless Eckert <eckert@i4.informatik.uni-erlangen.de>
Cc: linux1394-devel@lists.sourceforge.net

I wrote:
> Request packet and response packet contain a transaction label in their
> header, which together with source node ID and target node ID and the
> knowledge about eventual occurences of bus resets is used to associate
> requests and responses.

PS: Both packets carry the same value in their tlabel fields.
-- 
Stefan Richter
-=====-=-==- -=== =--==
http://arcgraph.de/sr/



