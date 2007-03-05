Message-ID: <45EC5677.6090203@vidiom.com>
Date: Mon, 05 Mar 2007 10:42:15 -0700
From: Marc Butler <marc@vidiom.com>
MIME-Version: 1.0
Subject: Re: find out iso channel(s) used by a given	node/(device-in-the-node)
	via libraw1394
References: <200703050007.l2507ZM1030770@turbo.physics.adelaide.edu.au>
	<1173053676.30699.7.camel@PISCES.MIT.EDU>
In-Reply-To: <1173053676.30699.7.camel@PISCES.MIT.EDU>
Reply-To: marc@vidiom.com
Content-Type: text/plain; charset=ISO-8859-1; format=flowed
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: linux1394-devel@lists.sourceforge.net

I'm not sure if I'm following correctly. However I think that querying 
the oMPR and oPCRs  defined in ISO/IEC61883 (part 1). Of particular 
interest is the ch8 (CMP) and ch9 (FCP) in the iso spec. Specifically 
Figure 12 describes the oPCR format which contains the channel number.

I am not very familiar with the current firewire libraries: however I 
think libiec61883 is a good place to start looking.

David Moore wrote:
> For IIDC cameras at least, the host which is doing the capturing is
> responsible for contacting the IRM and allocating a channel and
> bandwidth.  After doing so, the host then informs the camera of the
> selected ISO channel and then starts streaming.
>
> Other types of devices probably have different strategies.
>
> -David
>
> On Mon, 2007-03-05 at 10:37 +1030, Jonathan Woithe wrote:
>   
>> Hi Leon
>>
>>     
>>> my understanding of the isochronous channels is:
>>> the node (e.g. firewire camera) which sends isochronous data will be
>>> dynamically given a channel number (if possible) to send data on...
>>>       
>> Not exactly.  If a device (be it a video camera, audio interface or
>> whatever) wants to send data it contacts the so-called Isochronous Resource
>> Manager (IRM) to see if its desired channel is free.  If it is it is
>> assigned that channel making the channel unavailable to other devices on the
>> bus. If not it can test different channels until it finds one it can use.
>> When the device is finished with the channel it should inform the IRM of
>> this so the channel becomes free for others to use.
>>
>> Note that the above is a simplified picture of what happens.  A similar
>> management scheme is used for bus bandwidth.
>>
>> Bus-wide channel re-negotiation is triggered whenever a device is added to
>> or removed from the device.  All devices are signalled that their channel
>> allocations are void and the above process is carried out by each device.
>> This means (among other things) that when a device is pulled from the bus
>> its channels are automatically made available for others.
>>
>> Note that all this doesn't of course prevent a badly behaved host from
>> deciding to use a channel anyway but in practice this isn't an issue - such
>> a device would never work reliably.
>>
>> It is important to note that the IRM does not keep track of *who* has
>> requested the use of a channel - only that the channel has been acquired by
>> some host on the bus.
>>
>>     
>>> in terms of libraw1394 API, then:
>>> if I have 2 cameras attached to the same bus - i presume it is then
>>> possible that each camera will have its own channel to send data (e.g.
>>> DV) on...
>>>       
>> One would assume so, as long as the cameras had the ability to negotiate
>> channels as described above.
>>
>>     
>>> So, if I want to receive iso data from node A  - how would I find out
>>> the isochronous channel that this node (e.g. camera) is using? I don't
>>> want to use broadcast ch (63)... is there some kind of api call to
>>> obtain (if any) iso channels used by a given node. Ideally, one would
>>> like to have GUID (e.g. for the camera) and be able to say "ah, this
>>> camera is streaming on ch XXX" ... or may be I am not understanding
>>> the whole iso ch thing correctly...
>>>       
>> AFAIK there's nothing at the bus level which you can poll to find out which
>> iso channel has been grabbed by which device.  I think the only thing you
>> can do is grab iso packets and infer from those which is which.  For
>> example, each iso packet will include the source node ID so you could
>> cross-reference this with the GUIDs obtained when scanning the nodes earlier
>> to deduce which camera was which iso channel.
>>
>> Having said that, I *think* that video cameras all tend to use channel 63
>> for streaming their data.  Therefore, unless the cameras detect when others
>> are present and then opt for a different iso channel in this case, you will
>> be receiving all camera streams in one iso channel (63).  However, each iso
>> packet will still include a source node ID so it should be possible to
>> de-interleave the packets based on this node ID to produce two streams in
>> software - one per camera.
>>
>> Regards
>>   jonathan
>>
>> -------------------------------------------------------------------------
>> Take Surveys. Earn Cash. Influence the Future of IT
>> Join SourceForge.net's Techsay panel and you'll get the chance to share your
>> opinions on IT & business topics through brief surveys-and earn cash
>> http://www.techsay.com/default.php?page=join.php&p=sourceforge&CID=DEVDEV
>> _______________________________________________
>> mailing list linux1394-devel@lists.sourceforge.net
>> https://lists.sourceforge.net/lists/listinfo/linux1394-devel
>>     
>
>
> -------------------------------------------------------------------------
> Take Surveys. Earn Cash. Influence the Future of IT
> Join SourceForge.net's Techsay panel and you'll get the chance to share your
> opinions on IT & business topics through brief surveys-and earn cash
> http://www.techsay.com/default.php?page=join.php&p=sourceforge&CID=DEVDEV
> _______________________________________________
> mailing list linux1394-devel@lists.sourceforge.net
> https://lists.sourceforge.net/lists/listinfo/linux1394-devel
>   

-- 
Vidiom Systems (ADB Group Member)
T: +1 303 604 0800 F: +1 303 604 0080
10901 W. 120th Ave, Suite 230, Broomfield, CO, 80021, USA




