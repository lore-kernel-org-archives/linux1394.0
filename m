Message-ID: <45EF0C70.704@s5r6.in-berlin.de>
Date: Wed, 07 Mar 2007 20:03:12 +0100
From: Stefan Richter <stefanr@s5r6.in-berlin.de>
MIME-Version: 1.0
Subject: Re: How to do firewire asynchronous communication based on libraw1394
References: <BAY133-F18F3C3ED444F537510E327B67A0@phx.gbl>
In-Reply-To: <BAY133-F18F3C3ED444F537510E327B67A0@phx.gbl>
Content-Type: text/plain; charset=ISO-8859-1
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Jack Zhang <jckzhng@hotmail.com>
Cc: linux1394-devel@lists.sourceforge.net

Jack Zhang wrote:
> But how do I make them communicate through asynchronous mode?
> I tried raw1394_read and raw1394_wirte. They don't seem work.

At least one of the two peers has to set up an address range mapping.
That is, it has to define a CSR address range and back it up with
response handlers. In addition to response handlers, or partly as a
replacement of them, it may associate a memory buffer with the CSR
address range.

The other of the two peers can then write to or/and read from or/and do
lock operations on the address range at the former peer.
-- 
Stefan Richter
-=====-=-=== --== --===
http://arcgraph.de/sr/



