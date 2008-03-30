Message-ID: <47EFB02B.4010606@s5r6.in-berlin.de>
Date: Sun, 30 Mar 2008 17:22:19 +0200
From: Stefan Richter <stefanr@s5r6.in-berlin.de>
MIME-Version: 1.0
Subject: Re: Race between fw_send_request and fw_flush_transactions?
References: <200803080239.20048.jwilson@redhat.com>	
	<47D2A309.1080105@s5r6.in-berlin.de>	
	<1204995621.15471.13.camel@pisces.mit.edu>	
	<47D2D4B0.60906@s5r6.in-berlin.de>
	<1205002497.15471.25.camel@pisces.mit.edu>
In-Reply-To: <1205002497.15471.25.camel@pisces.mit.edu>
Content-Type: text/plain; charset=ISO-8859-1; format=flowed
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: David Moore <dcm@MIT.EDU>
Cc: linux1394-devel@lists.sourceforge.net

David Moore wrote on 2008-03-08:
> On Sat, 2008-03-08 at 19:02 +0100, Stefan Richter wrote:
>> David Moore wrote:
>>> In addition, it would be very nice to set a different value for the
>>> timer per-transaction, set by user-space.  In some cases, you know you
>>> are going to send a request that will take a long time for a response.
>> I'm under the impression that you have some actual, specific use cases 
>> in mind.  Doesn't writing into the local node's SPLIT_TIMEOUT register 
>> solve these use cases?
>>
> 
> The case I'm thinking of are some IIDC cameras where issuing the "reset"
> command often takes 3-4 seconds before we get the response since the
> hardware is slow.
> 
> Since it's only a single command, it would be really handy if only that
> transaction had a different timeout.  Playing with SPLIT_TIMEOUT seems
> like a bad idea since if multiple applications started playing with that
> on the same host, you would get unexpected results.  And the user might
> not have permission to modify the local node.

Note to self:
  1. Finish implementation of the fw-core transaction layer.
     We shall cancel transactions based on the request transmit timestamp
     rather than by a randomly firing timer.
  2. Add an API extension for David's feature request.  Using an extra
     timeout per transaction will be trivial after step 1.

>>> I would also argue that there should be a separate error code other than
>>> RCODE_CANCELLED for a split transaction timeout, just so there is no
>>> ambiguity about what happened.
>> RCODE_CANCELLED only happens when (the fw-core believes that) no 
>> response came in before split transaction timeout, or if an outbound 
>> response packet wasn't sent before timeout (as per OHCI 1.1 clause 
>> 7.1.5.3.3; it seems to me that the stack doesn't use this feature).
>>
> 
> Okay, fair enough.  I had thought there was an ioctl for "cancel
> transaction" which would result in RCODE_CANCELLED but I guess there's
> not.  Should there be?

I don't think anybody would need this.  The send_request ioctl returns 
immediately, and you get a response event later.  The application 
program or library can decide on its own how to deal with responses 
which arrive late during (but still within) the SPLIT_TIMEOUT window.

(Responses which arrive after timeout won't make it through to the 
userspace client; the client will instead get the synthesized response 
event with RCODE_CANCELLED.)
-- 
Stefan Richter
-=====-==--- --== ====-
http://arcgraph.de/sr/



