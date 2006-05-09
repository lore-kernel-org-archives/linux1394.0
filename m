Message-ID: <44611189.6060709@s5r6.in-berlin.de>
From: Stefan Richter <stefanr@s5r6.in-berlin.de>
MIME-Version: 1.0
Subject: Re: [patch] some performance optimisations for review
References: <445FAA60.1070107@joow.be>
In-Reply-To: <445FAA60.1070107@joow.be>
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Tue May  9 15:05:06 2006
Content-Type: text/plain; charset=us-ascii; format=flowed
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Pieter Palmers <pieterp@joow.be>
Cc: Linux1394-Devel <linux1394-devel@lists.sourceforge.net>

Pieter Palmers wrote:
> ohci1394.c:
...
>  - reorder the processing of interrupt events by the frequency at which 
> they (can) occur,

Be carefully with that. IMO error detection should stay first.
-- 
Stefan Richter
-=====-=-==- -=-= -=--=
http://arcgraph.de/sr/



