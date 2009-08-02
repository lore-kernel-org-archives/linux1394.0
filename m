Message-ID: <4A757B6D.2050305@s5r6.in-berlin.de>
Date: Sun, 02 Aug 2009 13:41:33 +0200
From: Stefan Richter <stefanr@s5r6.in-berlin.de>
MIME-Version: 1.0
Subject: transaction timeout (was Re: nosy with PCILynx (not v2))
References: <200908021058.n72AwS6q014165@mercury.physics.adelaide.edu.au>
In-Reply-To: <200908021058.n72AwS6q014165@mercury.physics.adelaide.edu.au>
Content-Type: text/plain; charset=ISO-8859-1; format=flowed
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Jonathan Woithe <jwoithe@localhost>
Cc: linux1394-devel@lists.sourceforge.net

Jonathan Woithe wrote:
>> 1394-2008 clause 8.3.2.2.6, furthermore clauses 7.2.1, 7.3.2, 8.3.1.2.
> 
> Thanks.

If you haven't he 2008 edition yet, 1394a-2000 (plus 1394-1995 
underneath) cover this too in the same clauses.  I haven't checked 
whether there are any important updates to transaction timeout in 
1394-2008.  Probably not.

>> We need to (a) expose it as a readable and writable CSR, (b) let 
>> fw-ohci's AT-Req handler pass the request sent timestamp up to fw-core, 
>> (c) rewrite fw-core's transaction timeout timer to base the timeout on 
>> this timestamp and on the variable split timeout.
> 
> So this is more a case of the new stack not implementing any of this which
> then impacts negatively on FFADO which really needs *some* degree of support
> in this area.  Got it.

It's a matter of interoperability with a number of devices.  I heard 
BridgeCo BeBoB based devices are mainly affected.  At the moment though 
the isochronous I/O issue is the more serious one since it affects all 
audio devices.

>> In the long run we should also look into propagation of SPLIT TIMEOUT 
>> register contents to all nodes by the bus manager code, but I'm not sure 
>> yet whether it's worth the trouble, how to do this effectively, and how 
>> strictly to the spec it should be done.
> 
> I guess time will tell whether it's a practical requirement or not.

It doesn't appear to be required for FFADO; at least the known affected 
devices evidently don't care what their own SPLIT TIMEOUT register contains.

It would only matter to nodes which really take care not to send 
responses at a more than split timeout after request reception.  (Ah, I 
forgot; when we implement this register we should also modify our 
response code in fw-core's transaction layer accordingly.  But this too 
is not of importance to FFADO.)

In theory, there could be devices which initiate an operation according 
to the request, finish it later than split timeout, then don't send a 
response packet because of that, and undo or don't undo the operation... 
If there are any of such devices, than such a behavior would only become 
known if somebody conducted some targeted experiments with the device's 
SPLIT TIMEOUT register.
-- 
Stefan Richter
-=====-==--= =--- ---=-
http://arcgraph.de/sr/



