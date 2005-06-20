Message-ID: <42B70BF7.2050604@s5r6.in-berlin.de>
From: Stefan Richter <stefanr@s5r6.in-berlin.de>
Reply-To: linux1394-devel@lists.sourceforge.net
MIME-Version: 1.0
Subject: Re: raw1394_start_async_stream help
References: <20050519144328.91962.qmail@web33013.mail.mud.yahoo.com> <42B52E3E.5050302@s5r6.in-berlin.de>
In-Reply-To: <42B52E3E.5050302@s5r6.in-berlin.de>
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Mon Jun 20 11:27:46 2005
Content-Type: text/plain; charset=us-ascii; format=flowed
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: linux1394-devel@lists.sourceforge.net
Cc: Joseph Richey <runner_31337@yahoo.com>

I wrote:
> On 2005-05-19 Joseph Richey wrote:
>> - For reception, do you just use the standard iso
>> reception api, listing on the same channel?
> 
> Good question.

OK, Steve K. just described it in another thread.
It's nothing else than iso reception in packet-per-buffer mode.
-- 
Stefan Richter
-=====-=-=-= -==- =-=--
http://arcgraph.de/sr/



