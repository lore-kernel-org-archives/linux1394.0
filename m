Message-ID: <4458C31C.1030105@joow.be>
From: Pieter Palmers <pieterp@joow.be>
MIME-Version: 1.0
Subject: Re: [Freebob-devel] sample rate
References: <443C3C3F.9060402@monom.org> <444BCF08.2090800@monom.org> <200605030027.32498.wagi@monom.org> <44587D46.8070907@s5r6.in-berlin.de> <4458AF6E.6010000@monom.org>
In-Reply-To: <4458AF6E.6010000@monom.org>
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Wed May  3 07:51:04 2006
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 8bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Daniel Wagner <wagi@monom.org>
Cc: Stefan Richter <stefanr@s5r6.in-berlin.de>, freebob-devel@lists.sourceforge.net, Dan Dennedy <dan@dennedy.org>, Linux1394-Devel <linux1394-devel@lists.sourceforge.net>

Daniel Wagner wrote:
> Stefan Richter wrote:
> 
>> Daniel Wagner wrote:
>>
>>>   6. AV/C operations (p13)
>>>
>>>   AV/C commands transmitted by a controller and the associated   
>>> response(s) returned by the target are called an AV/C transaction.   
>>> An AV/C transaction consists of one AV/C command frame addressed to 
>>> the   target’s FCP_COMMAND register and zero or more AV/C response
>>>   frames addressed to the controller’s FCP_RESPONSE register. Unless 
>>>   stated otherwise within individual command descriptions, it is assumed
>>>   that at least one response will be returned.
>>>
>>>   (AV/C Digital Interface Command Set General Specification, Rev 3.0)
>>
>>
>> In other words, an AV/C transaction with AV/C response(s) consists of 2
>> (or more) IEEE 1394 transactions, right?
>>
>> A = controller node, B = target node
>>
>>     A -> 1394 write request subaction -> B   |= AV/C request
>>     A <- 1394 write response subaction <- B  |
>>     A <- 1394 write request subaction <- B      |= AV/C response
>>     A -> 1394 write response subaction -> B     |
>>
>> or
>>
>>     A -> 1394 write request subaction -> B   |= AV/C request
>>     A <- 1394 write response subaction <- B  |
>>     A <- 1394 write request subaction <- B      |= AV/C response 1
>>     A -> 1394 write response subaction -> B     |
>>     A <- 1394 write request subaction <- B    |= AV/C response 2
>>     A -> 1394 write response subaction -> B   |
>>
>> The last two 1394 transactions could actually be interleaved if A isn't
>> responding immediately.
>>
>> (And an AV/C transaction without AV/C response is of course a single
>> 1394 transaction.)
> 
> 
> Yes, at least that's what I understand from the specification.
I see it otherwise:
The spec discriminates between two types of transactions: "immediate" 
and "deferred" (8.1.1 & 8.1.2).

The immediate transaction definition gives:
"In an immediate transaction any response except CHANGED and INTERIM may 
be returned...
...The transaction is complete when the target writes the AV/C response 
frame to the controller."
This implicates that only one response frame can be written, as the 
transaction is finished after writing a response frame.


Also from the spec:
8.2 AV/C transaction rules
...
2) For immediate transactions, the target shall return a response code 
other than INTERIM within 100 milliseconds as a final response...
...The return of any response code other than INTERIM marks the 
transaction completed and the target is normally ready to accept other 
AV/C transactions.

For me it is pretty obvious that INTERIM is the only way multiple 
response frames can be returned.

>> Anyway, I take it from your other post that this issue is resolved...
> 
> 
> Yep, I know how to circumstance the two response problem. But the 
> problem with the more than one response problem remains. I assume that 
> there are not many devices which depend on this behavior.
> 
>> [from the other post:]
>>
>>> The request I send to the device is not addressed correctly. I am 
>>> sending a signal source to the music subunit and the unit and the 
>>> music subunit answer this request. This is a bug in the firmware.
>>
>>
>> Are you sure this is a firmware bug? Does the AV/C spec explicitly
>> forbid this?
> 
> 
> Yes, I have checked with our AV/C guru and he admitted that this is a 
> bug. I have addressed with my request the subunit which response 
> correctly with 'not implemented' but also the unit response to the 
> command. Normally this command should only addressed to the unit and not 
> to the subunit. Through my wrong understanding I discovered this bug in 
> the firmware. Well, bad luck.
> 
> On the other hand this is a legal behavior according the spec though not 
> very clever in my opinion. How do you know when the last response has 
> arrived? libavc1394 is not designed to handle this situation. As long no 
> manufacture uses this feature there is no problem.
> 
I think this is not legal, due to 7.3.4. This part says: "Taken 
together, the subunit_type and subunit_ID fields...
...The values in these fields remain unchanged in the response frame."

Which I believe is not the case if the unit responds to a request 
directed to a subunit.

Greets,

Pieter



