Message-ID: <439DD099.5080503@s5r6.in-berlin.de>
From: Stefan Richter <stefanr@s5r6.in-berlin.de>
MIME-Version: 1.0
Subject: Re: How can I get the number of ISO channels of a card?
References: <1134279591.2425.11.camel@localhost>	 <439C097A.6030403@s5r6.in-berlin.de> <1134300814.2425.29.camel@localhost>	 <439C13FA.8040401@s5r6.in-berlin.de> <1134308184.2425.60.camel@localhost>	 <439C4D48.8000702@s5r6.in-berlin.de>  <439C5400.8050000@s5r6.in-berlin.de> <1134394489.2345.54.camel@localhost>
In-Reply-To: <1134394489.2345.54.camel@localhost>
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Mon Dec 12 11:35:15 2005
Content-Type: text/plain; charset=us-ascii; format=flowed
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Damien Douxchamps <damien@douxchamps.net>
Cc: linux 1394 development list <linux1394-devel@lists.sourceforge.net>

Damien Douxchamps wrote:
> On Sun, 2005-12-11 at 17:29 +0100, Stefan Richter wrote:
> 
>>I wrote:
>>
>>>If we speak about iso channels and bandwidth:
>>
>>...
>>
>>>However, how far it can be _automated_ is another topic. Just one of the 
>>> problems is that _who_ allocates/ reallocates/ deallocates is specific 
>>>to application protocols. I.e. is the talker, a listener, or another 
>>>node responsible for it?
>>
>>An older discussion about it, you surely remember it:
>>http://sourceforge.net/mailarchive/forum.php?thread_id=3632976&forum_id=5389
> 
> Yes indeed ;-) The problem is that it only works if every app does
> reserve bandwidth and very few (if any) is doing that (IIRC).

Isochronous resource management is purely voluntary. I suppose many 
application programs take shortcuts and just don't implement it. One can 
certainly get away without iso resource management in a lab environment 
or controlled industrial environment, or if users have low expectations.

>>Steps involved in talking with the IRM:
>>http://marc.theaimsgroup.com/?l=linux1394-devel&m=109979055921850
>>
>>The IRM's node ID can be found from the local node's topology map, or 
>>simpler with raw1394_get_irm_id().

What I described there is based on IEEE 1394-1995. IEEE 1394a-2000 
describes a slightly simpler procedure.
-- 
Stefan Richter
-=====-=-=-= ==-- -==--
http://arcgraph.de/sr/



