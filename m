Message-ID: <4A7C3959.3070407@s5r6.in-berlin.de>
Date: Fri, 07 Aug 2009 16:25:29 +0200
From: Stefan Richter <stefanr@s5r6.in-berlin.de>
MIME-Version: 1.0
Subject: Re: Another broken OHCI 1.1 chip. Remove dual buffer code from
	firewire-ohci?
References: <4A7C34A6.3030306@s5r6.in-berlin.de>
In-Reply-To: <4A7C34A6.3030306@s5r6.in-berlin.de>
Content-Type: text/plain; charset=ISO-8859-1; format=flowed
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: linux1394-devel@lists.sourceforge.net

Stefan Richter wrote:
> it has been reported on libdc1394-devel that dual buffer IR DMA does not 
> work with LSI/Agere FW643, while firewire-ohci forced to 
> packet-per-buffer IR DMA does work.
> 
> (I would have liked to link to the report in the libdc1394-devel list 
> archive now but, as usual, lists.sourceforge.net has infinite response 
> times at the moment.)

Ah, here is the report:
http://sourceforge.net/mailarchive/message.php?msg_name=4A7C0594.2020208%40gmail.com

And the thread leading up to that:
http://sourceforge.net/mailarchive/forum.php?thread_name=4A69AB01.8040804%40gmail.com&forum_name=libdc1394-devel

I suppose sourceforge.net/mailarchive's target audience are people who 
serve a life sentence, or those who aspire to one and just need the 
final kick.
-- 
Stefan Richter
-=====-==--= =--- --===
http://arcgraph.de/sr/



