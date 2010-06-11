Message-ID: <4C121CC9.8090707@s5r6.in-berlin.de>
Date: Fri, 11 Jun 2010 13:23:53 +0200
From: Stefan Richter <stefanr@s5r6.in-berlin.de>
MIME-Version: 1.0
Subject: Re: [PATCH 05/16] firewire: add CSR NODE_IDS support
References: <1276157325-12606-1-git-send-email-clemens@ladisch.de>
	<1276157325-12606-6-git-send-email-clemens@ladisch.de>
	<4C111442.7070803@s5r6.in-berlin.de> <4C11EA1A.3020800@ladisch.de>
In-Reply-To: <4C11EA1A.3020800@ladisch.de>
Content-Type: text/plain; charset=ISO-8859-1
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Clemens Ladisch <clemens@ladisch.de>
Cc: linux1394-devel@lists.sourceforge.net

Clemens Ladisch wrote:
> Stefan Richter wrote:
>> Clemens Ladisch wrote:
>>> The NODE_IDS register, and especially its bus_id field, is quite
>>> useless because 1394.1 requires that the bus_id field always stays
>>> 0x3ff.  However, the 1394 specification requires this register on all
>>> transaction capable nodes, and the Base 1394 Test Suite tests for it,
>>> so we better implement it.
>> TA 2002005/1.0 (dated 2004-05-19) surely does not beat IEEE 1394.1-2004
>> (IEEE approved 2004-12-08, ANSI approved 2005-04-12).  Unfortunately,
>> IEEE 1394-2008 kept the old definition of NODE_IDS.bus_ID's read value
>> == last write.  Perhaps simply because nobody of the editors remembered
>> that NODE_IDS' definition has been revised after IEEE 1394-1995?
> 
> I've read in some mailing list archive (unfortunately, I don't remember
> exactly where) that the people were aware that NODE_IDS isn't useful for
> 1394.1.
> 
> However, 1394.1 is not a part of the 1394 standard itself,

And Node_IDs is not an IEEE 1394 register, it is an IEEE 1212 register.
(BTW, IEEE 1212-2004 withdrew many of the definitions of Node_IDs of
IEEE 1212-1994.  In particular, read and write effects of
Node_IDs.node_ID were redefined as bus-dependent.)

> so 1394.1's restriction that nobody writes NODE_IDS does not change
> the fact that

More precisely, there is no such restriction.  1394.1 only says that
Node_IDs.bus_id's value is fixed.

Particularly:  "The bus_ID field is fixed at 3FF_16 by this standard;
the local_ID field and remaining bus-dependent fields require
bus-dependent information to be modified correctly."  Alas we are left
to guess whether it is externally modifiable.  (Internal modification is
necessary at the local_ID part of course.)

> 1394-conforming nodes still have to implement this register.

OK, after having reread the specs and thought more about it:

IEEE 1394 (any revision) requires nodes to respond to requests with a
non-local destination bus ID that matches the nodes' Node_IDs.bus_ID.

This is a stub feature that has no practical use, but it seems we really
should implement it to remain on the safe side regarding our transaction
response behaviour.

>> I do wonder though whether the write branch isn't actually wrong.
>> ...
>> Per IEEE 1394.1 clause 4.1 and 7.1 ff, the source bus ID of a request or
>> response shall be 3ff (local bus) when sent by a requester or responder.
>>
>> So, AFAIU NodeID.busNumber must be left at 3ff at all times.
> 
> But the OHCI driver never sets the srcBusID flag in the AT data, so the
> source bus ID already _is_ 3ff, regardless of what's in NodeID.

Sure.  I was only worried about physical response DMA.  However, after
having read it all again, I realize that OHCI's clause 12.3 "Physical
Responses" is compatible with both IEEE 1394 and IEEE 1394.1.

OK. I correct myself and agree that your implementation is the way to go.
-- 
Stefan Richter
-=====-==-=- -==- -=-==
http://arcgraph.de/sr/



