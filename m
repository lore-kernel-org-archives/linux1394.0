Message-ID: <4C0FA214.6010904@s5r6.in-berlin.de>
Date: Wed, 09 Jun 2010 16:15:48 +0200
From: Stefan Richter <stefanr@s5r6.in-berlin.de>
MIME-Version: 1.0
Subject: Re: Broadcasts?
References: <4C0CDAAF.7080408@ladisch.de> <4C0EA265.3000009@s5r6.in-berlin.de>
	<4C0F49E7.5070805@ladisch.de>
In-Reply-To: <4C0F49E7.5070805@ladisch.de>
Content-Type: text/plain; charset=ISO-8859-1
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Clemens Ladisch <clemens@ladisch.de>
Cc: linux1394-devel@lists.sourceforge.net

Clemens Ladisch wrote:
> Stefan Richter wrote:
>> Regarding Split_Timeout, I have only heard of a need to change it on the
>> local node, but not on the entire bus.  This is done as a workaround
>>   - for some obscure IIDC cameras (so obscure apparently that nobody
>>     ever added adjustment of Split_Timeout to libdc1394 --- so I
>>     conclude that there isn't actually any real need for this),
>>   - for higher-end BeBoB based audio devices with many simultaneously
>>     routed channels, AFAIU.  This is a real enough use case that it
>>     got added to ffado long ago.
>> But again, there is only a need to change the local node's
>> Split_Timeout, not that on any other node.
> 
> When the other node takes longer for its ack, it should have a longer
> split timeout in theory, but these devices obviously don't care about
> the spec anyway.

Does anybody know whether these devices modify their own or the BM's
Split_Timeout?  (They very probably do not.)  Or do their vendors
provide initiator-like drivers that modify the Split_Timeout on a node
other than the local node and rely on the BM to set the initiator node's
Split_Timeout?  (Very unlikely too.)

> It might be useful to add the ability to specify a different timeout for
> specific transactions (which would be required for bridge-aware nodes,
> if they existed).

A pro pos per-transaction timeout:  While the spec tells us when the
timeout period of a transaction begins and that the value of
Split_Timeout controls the length of this period, it ( = IEEE 1394) does
not tell us what to do if the value of Split_Timeout changes while a
transaction is in flight.  But at least IEEE 1212 has something to say
about this:  "Updates of a node's SPLIT_TIMEOUT register while split
transactions are active may have undesirable side effects."  :-)

Which split timeout to choose for a write transaction to Split_Timeout
itself? :-)  (Assuming that it is neither a broadcast write nor a
unified transaction.)

>> Besides, how hard is a Bus Manager supposed to try to keep
>> Split_Timeout uniform across the bus?
> 
> The language in the spec doesn't leave much choice:
> | The bus manager, if present, shall insure that all nodes on the bus
> | have identical values in their SPLIT_TIMEOUT registers.

Which doesn't fully answer the question.  Is the bus manager supposed to
frequently poll Split_Timeout from all nodes?  Surely not.

How to read Split_Timeout?  It is two quadlets wide, but only quadlet
reads are required by IEEE 1212 to be implemented, and I am not aware of
any different requirement in IEEE 1394.  Hence, atomic reads are not
supported by the spec.  So, if it cannot be read atomically, you
ultimately cannot know for certain what the value on a given node is at
any moment.

When to read Split_Timeout?  It can be changed on any node, any time,
without the BM having a chance to notice.  Another reason why the BM or
any node at all cannot know what the value of Split_Timeout on a given
node is.

What value of Split_Timeout to choose for propagation over the bus? The
highest one?  The minimum one?  One from a node that is more equal than
others?  --- Well, this question is rather moot, given the fact that the
BM simply cannot know for certain what the values of Split_Timeout are
on the other nodes.

How to write Split_Timeout?  Again, atomic writes are not supported by
the spec.  Plus, there is your initial question regarding unicast write
vs. broadcast write, and the thing with disturbance of active
transactions mentioned above.

When to write Split_Timeout?  Surely 'as soon as possible when a value
for propagation has been chosen', but the question has to be raised
nevertheless.

To conclude:

  - It is hard (in theory impossible) for the BM to ensure a uniform
    Split_Timeout across all nodes.

  - It is even harder (in theory?? impossible) for the BM to ensure
    a uniform Split_Timeout across all nodes that is of the _desired_
    value in a given scenario.  Because, _which_ one is the "desired"
    value?

The whole concept of Split_Timeout could actually work if it was more
and differently specified.

>> So, if you ask me:  Why bother.
> 
> For nodes that actually implement the register,

(According to the spec, all transaction capable nodes --- which in
practice equals _all_ 1394 nodes with a link layer --- are required to
implement it.  But as I said, there are deficiencies in the "*how* to
implement it" department of the IEEE 1212 and 1394 specs.)

> having bus-wide
> consistent values is required to detect timeouts correctly.

Indeed.  And in face of the above mentioned points that are glossed over
in the specs, the best way to ensure consistent Split_Timeout is to
never change it from its initial value. ;-)

> The standard requires it, so other devices might rely on the BM to do
> this.  If we waited until we found such a device, it would be too late.

Experience says that there are no devices/ device firmwares that care
whether Split_Timeout is at its default or not.  And since IEEE 1394 is
not exactly a platform with a wealth of new developments (anymore),
extrapolations from this experience into the future are not overly unsafe.

> Additionally, the Base 1394 Test Suite checks that the BM does this
> after a bus reset, so this would be of interest for anybody who wanted
> to put the 1394 logo on a Linux-based device.  (And no, I don't know of
> anybody who'd wanted to).

What is "this"?  Is "this" a magical method that answers my above
questions?  :-)
-- 
Stefan Richter
-=====-==-=- -==- -=--=
http://arcgraph.de/sr/



