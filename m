Message-ID: <4C87E5A2.2080808@s5r6.in-berlin.de>
Date: Wed, 08 Sep 2010 21:36:02 +0200
From: Stefan Richter <stefanr@s5r6.in-berlin.de>
MIME-Version: 1.0
Subject: Re: [PATCH] firewire: ohci: activate cycle timer register quirk on
	Ricoh	chips
References: <1283801445-13406-1-git-send-email-holin@iki.fi>
In-Reply-To: <1283801445-13406-1-git-send-email-holin@iki.fi>
Content-Type: text/plain; charset=ISO-8859-1
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Heikki Lindholm <holin@iki.fi>
Cc: linux1394-devel@lists.sourceforge.net

Heikki Lindholm wrote:
> The Ricoh FireWire controllers appear to have the non-atomic cycle
> timer register access bug, so, activate the driver workaround by
> default.
> 
> The behaviour was observed on:
> Ricoh Co Ltd R5C552 IEEE 1394 Controller [1180:0552] and
> Ricoh Co Ltd R5C832 IEEE 1394 Controller [1180:0832] (rev 04).

Thanks for the patch, and also thanks to your friend who tested the other
controller.  Committed to linux1394-2.6.git.
-- 
Stefan Richter
-=====-==-=- =--= -=---
http://arcgraph.de/sr/



