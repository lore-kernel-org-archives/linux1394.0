Message-ID: <4B27E98E.7050102@s5r6.in-berlin.de>
Date: Tue, 15 Dec 2009 20:54:54 +0100
From: Stefan Richter <stefanr@s5r6.in-berlin.de>
MIME-Version: 1.0
Subject: Re: [PATCH 0/4] FCP multiplexing
References: <4B274305.905@ladisch.de>
In-Reply-To: <4B274305.905@ladisch.de>
Content-Type: text/plain; charset=ISO-8859-1
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Clemens Ladisch <clemens@ladisch.de>
Cc: linux1394-devel@lists.sourceforge.net

Clemens Ladisch wrote:
> This patch series changes the address handlers so that they can be
> restricted to requests from a specific node.

The subject "FCP multiplexing" for this patch series is not quite correct:

FCP_RESPONSE multiplexing would work with the patch set but _only_ if
all FCP_RESPONSE listeners specify an exclusive fw_device each.  But
this does not work with libraw1394 (and can't be made to work with
libraw1394 v2) nor with firedtv (though firedtv could be changed to work
that way).

FCP_REQUEST multiplexing can't work that way because an FCP target
generally needs to receive requests from all nodes.
-- 
Stefan Richter
-=====-==--= ==-- -====
http://arcgraph.de/sr/



