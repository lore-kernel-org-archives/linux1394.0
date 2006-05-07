Message-ID: <445DBE4D.208@s5r6.in-berlin.de>
From: Stefan Richter <stefanr@s5r6.in-berlin.de>
MIME-Version: 1.0
Subject: Re: [PATCH] sbp2: use __attribute__((packed)) for on-the-wire structures
References: <tkrat.686ccf55770890af@s5r6.in-berlin.de>
In-Reply-To: <tkrat.686ccf55770890af@s5r6.in-berlin.de>
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Sun May  7 02:33:01 2006
Content-Type: text/plain; charset=us-ascii; format=flowed
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
Cc: linux1394-devel@lists.sourceforge.net

I wrote:
> It seems to have worked without the attribute during all the years
> just because sizes of all struct members are multiples of 32 bits.

They are actually multiples of quadlets.

The attribute "packed" could perhaps become useful to replace some 
set/get macros by splitting bitfields into separate struct members.
-- 
Stefan Richter
-=====-=-==- -=-= --===
http://arcgraph.de/sr/



