From: Andrew Hogue <hogue@cs.yorku.ca>
Subject: Re: Hanging on dc1394_dma_multi_capture
In-Reply-To: <1061314817.31626.3.camel@dan>
Message-ID: <Pine.LNX.4.56.0308191345540.10778@nemesis.cs.yorku.ca>
References: <Pine.LNX.4.56.0308141502540.2333@nemesis.cs.yorku.ca> 
 <1060891904.23297.192.camel@dan>  <Pine.LNX.4.56.0308180844020.1517@nemesis.cs.yorku.ca>
  <Pine.LNX.4.56.0308180926360.1475@nemesis.cs.yorku.ca>  <1061299913.31347.12.camel@dan>
  <Pine.LNX.4.56.0308191339130.10778@nemesis.cs.yorku.ca> <1061314817.31626.3.camel@dan>
MIME-Version: 1.0
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Tue Aug 19 11:41:08 2003
Content-Type: TEXT/PLAIN; charset=US-ASCII
Content-Transfer-Encoding: 8bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Dan Dennedy <dan@dennedy.org>
Cc: linux1394-devel@lists.sourceforge.net, libdc1394-devel <libdc1394-devel@lists.sourceforge.net>

Hi,

> I was going to suggest issuing a bus reset in gscanbus. You could try
> resetting a few times.

Yeah, although it sometimes flips into an unwanted configuration after a
bus reset it doesn't seem as though it is guaranteed to fix the problem
even after a few resets...

> The solution is to use a subversion version of
> ieee1394 as the fix is newer than any released kernel.

I'll grab it and see.

Thanks a bunch,

-- Andrew





