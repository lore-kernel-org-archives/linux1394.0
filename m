Message-ID: <40BFBA5E.9010208@key.net>
From: Travis Griggs <tgriggs@key.net>
MIME-Version: 1.0
Subject: difference between the multi and single recv init api's.
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Thu Jun  3 16:56:03 2004
Content-Type: text/plain;
	charset="us-ascii";
	format="flowed"
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Linux1394 <linux1394-devel@lists.sourceforge.net>
Cc: Dan Maas <dmaas@maasdigital.com>

We had some code that was running multi channel receive. We thought we'd 
try it with single receive mode (we wanted to play with packet per 
buffer). It flopped, was nearly abandoned. Kept core dumping and 
hanging. It turned out that in this mode, or with this API, don't know 
which, the packet byte size needs to be +8, I assume to accomodate the 
headers. As an application programmer, I'd think I'd want the API to 
just hide that from me. It seems like at BARE MINIMUM, something as to 
the effect should be put in the .h file.

-- 
Travis Griggs
Objologist
Key Technology
Achille's Heel?!?! What about "Goliath's Forehead"

-----------------------------------------
DISCLAIMER: This email is bound by the terms and conditions described at
http://www.key.net/disclaimer.htm




