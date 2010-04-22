Message-ID: <4BD0C715.3080603@s5r6.in-berlin.de>
Date: Fri, 23 Apr 2010 00:00:53 +0200
From: Stefan Richter <stefanr@s5r6.in-berlin.de>
MIME-Version: 1.0
Subject: Re: [PATCH libraw1394] Fixed stale reset data when driver doesn't
	send	bus reset
References: <1271953338-5014-1-git-send-email-phurley@charter.net>	<4BD09999.1030204@s5r6.in-berlin.de>
	<1271970662.3190.685.camel@thor>
In-Reply-To: <1271970662.3190.685.camel@thor>
Content-Type: text/plain; charset=ISO-8859-1
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Peter Hurley <phurley@charter.net>
Cc: linux1394-devel@lists.sourceforge.net

Peter Hurley wrote:
> Stefan Richter wrote:
>> Peter Hurley wrote:
>>> When the kernel driver discovers skipped bus generations, it doesn't send
>>> bus resets to the clients (the /dev nodes have been destroyed).
>> Not generally.  Normally fw-core retains a device that is pending for
>> removal.  If it discovers a "new" device that matches an old one in the
>> to-delete queue, it revives the old device.  This is fully transparent
>> to upper layers (kernel drivers and usermode drivers alike).
>>
>> A devices, and consequently its character device file, is only destroyed
>> and a new one created due to skipped bus generations if no matching
>> "new" device has been discovered within 2 seconds after the very last
>> bus reset.
> 
> I was simply trying to be informative to others that the driver doesn't
> forward all bus resets to clients (which libraw1394 clearly relied
> upon).

Hmm, yes and no...  firewire-core's interface is per device; when
device went away, there simply aren't any bus reset events (or any
events at all) anymore that could be issued to userspace.

libraw1394 OTOH is a wrapper around the old raw1394 interface which is
bus-centric.  libraw1394's backend to firewire-core tries hard to
translate from higher to lower level but there limitations and there are
bugs of course...

> I should have been clearer here that I don't necessarily consider
> the driver at fault.

OK. :-)

>>> Here's a
>>> log showing the kernel event sequence:
>>>
>>> << unplugged cable >>
>>>
>>> firewire_ohci: 1 selfIDs, generation 77, local node ID ffc0
>>> firewire_ohci: selfID 0: 807f8852, phy 0 [--.] S400 gc=63 +0W Lci
>>>
>>> << plugged cable back in >>
>>>
>>> firewire_ohci: 2 selfIDs, generation 79, local node ID ffc0
>>> firewire_ohci: selfID 0: 807f8890, phy 0 [p-.] S400 gc=63 +0W Lc
>>> firewire_ohci: selfID 0: 817f8cd6, phy 1 [c--] S400 gc=63 -3W Lci
>>> firewire_core: skipped bus generations, destroying all nodes
[...]
>>> firewire_ohci: selfID 0: 80458c94, phy 0 [p--] S400 gc=5 -3W Lc
>>> firewire_ohci: selfID 0: 814588d2, phy 1 [c-.] S400 gc=5 +0W Lci
>>> firewire_core: BM lock failed, making local node (ffc1) root.
>>> firewire_core: created device fw0: GUID 0800460301c2d69e, S400, 2 config ROM retries
>>> firewire_core: created device fw1: GUID 00053d00807ac5b4, S400, 2 config ROM retries
>>>
>>> Both machines were running 2.6.33.
>> Why was the local node lost at all?  Even if the burst of resets goes on
>> for an hour and a half, it should be rediscovered after the last reset
>> in the reset series and reinstated instead of "created...".
> 
> The outcome is racy - sometimes the node is "rediscovered", sometimes
> "created". I plan to look into why.

If your fw_send_request "DoS" generator ran at that time, then it would
explain it.

>>> (It's moderately amusing seeing all
>>> the bus resets as each juju node ruthlessly tries to bus-master).
>> Well, then there is a bug in the BM work.  Perhaps in conjunction with
>> the "destroying all nodes" situation which didn't exist when the BM work
>> was implemented.
> 
> This is probably related to the transaction saturation. The BM work
> tries to transact the bus manager csr and if that fails (eg, an
> RCODE_SEND_ERROR from the local node because the tlabel mask is full)
> then it will attempt to force yet another reset.

OK.  So this problem would go away if/weh we get the tlabel flush timer
issue right.

>>> This patch to libraw1394 updates its internal data when getting the inotify.
>> Is this actually about libraw1394 not handling node removal correctly yet?
> 
> Basically. In this case, it's more about libraw1394 not handling node
> addition correctly.
> 
>>> There's also a minor fix to update the local_device field on bus reset.
>> In the future, please submit independent fixes separately.
> 
> Of course. It's just that the fixes overlapped each other (see the
> local_device fix in the handle_inotify() changes). I will make sure to
> include only one fix per patch in the future.
> 
>>> =============================================
>>>
>>> Under certain circumstances, the kernel driver doesn't send a bus
>>> reset event. For example, when a bus reset generation has been skipped,
>>> the kernel driver deletes all nodes and rebuilds the bus tree. To catch
>>> these cases, the current bus state is updated during inotify handling
>>> (when the /dev node has been added).
>> (As I said, this is not about skipped bus generations.  There is nothing
>> about skipped bus generations in themselves that libraw1394 should have
>> to worry about.  What libraw1394 needs to handle (but is still buggy in
>> this regard) is when nodes are removed.)
> 
> Agreed. Skipped bus generations isn't the problem, nor is the driver's
> resultant behavior. More just a case of an unanticipated abi expectation
> for which libraw1394 should be handling.

OK, thanks for helping me understand what's the issue here.

>>> ---
>>>  src/fw.c |   29 +++++++++++++++++++++++++++++
>>>  1 files changed, 29 insertions(+), 0 deletions(-)
>>>
>>> diff --git a/src/fw.c b/src/fw.c
>>> index d525ac9..8527c7b 100644
>>> --- a/src/fw.c
>>> +++ b/src/fw.c
>>> @@ -284,6 +284,7 @@ handle_device_event(raw1394handle_t handle,
>>>  		if (u->bus_reset.node_id != u->bus_reset.local_node_id)
>>>  			return 0;
>>>  
>>> +		fwhandle->local_device = &fwhandle->devices[i];
>>>  		memcpy(&fwhandle->reset, &u->bus_reset, sizeof fwhandle->reset);
>>>  		return fwhandle->bus_reset_handler(handle,
>>>  						 u->bus_reset.generation);
>>> @@ -388,6 +389,16 @@ handle_inotify(raw1394handle_t handle, struct epoll_closure *ec,
>>>  		return -1;
>>>  	}
>>>  
>>> +	if (reset.node_id != reset.local_node_id)
>>> +		return 0;
>>> +	
>>> +	fwhandle->local_device = &fwhandle->devices[i];
>>> +
>>> +	if (fwhandle->generation != reset.generation) {
>>> +		memcpy(&fwhandle->reset, &reset, sizeof(reset));
>>> +		return fwhandle->bus_reset_handler(handle, reset.generation);
>>> +	}
>>> +
>>>  	return 0;
>>>  }
>>>
>> And what happens if the client is not permitted to access the local
>> node's /dev/fw?
> 
> (I assume by that you mean when the client *does* have access to a
> remote node's /dev/fw.)

This is the standard case with usual installations and clients run by a
non-root user.

> I'll experiment with that but I believe that libraw1394 will get very
> lost.

I was about to ask whether you put the bus_reset_handler invocation
there to make sure that it is called exactly once during a
handle-inotify run...  But now I'm seeing that handle_device_event::case
FW_CDEV_EVENT_BUS_RESET contains the same early return if node != local
node...  Hmm, what's up with that?  A big overlooked bug from times when
differentiated device file permissions hadn't yet been put into practice?
-- 
Stefan Richter
-=====-==-=- -=-- =-==-
http://arcgraph.de/sr/



