Message-ID: <4299E931.8030406@s5r6.in-berlin.de>
From: Stefan Richter <stefanr@s5r6.in-berlin.de>
MIME-Version: 1.0
Subject: Re: PL3507 and testing Al Viro's patch
References: <46a038f9050528042830d7d535@mail.gmail.com> <46a038f90505290629249a53d2@mail.gmail.com>
In-Reply-To: <46a038f90505290629249a53d2@mail.gmail.com>
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Sun May 29 09:10:53 2005
Content-Type: text/plain; charset=us-ascii; format=flowed
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: linux1394-devel@lists.sourceforge.net
Cc: Martin Langhoff <martin.langhoff@gmail.com>

Martin Langhoff wrote:
[...]
> The other thing is... I don't know how to query the enclosure for the
> version string of the firmware.

sbp2's sbp2_parse_unit_directory() parses the config ROM and prints a 
firmware revision value if debug logging is enabled or 
force_inquiry_hack=1 was given. Whether this value helps for this 
specific problem is another question.

BTW, there is also a ROM field that should identify the command set that 
is implemented by a unit. Units which implement RBC (and are therefore 
affected by Al Viro's patch) should feature a sbp2_command_set of 
0x104D8. But I am not sure whether this value is unique to RBC. AFAIU, 
the command set is identified later by the scsi driver from the response 
to the inquiry command, i.e. not by evaluating the config ROM.

[...]
>> Are ieee1394/ohci1394 logging anything suspicious? Is sbp2 reporting
>> aborted commands? Or are the problems beginning at the SCSI commands'
>>  and responses' level?
> 
> Definitely sbp2 command aborted, followed by the scasi layer reporting
> that it can't read the disk partition table, and then the device is
> offlined.

So there are the "aborting sbp2 command"s again.

[...]
> I'll try 2.4 in a couple of days. There are a few bits of this
> hardware that seem to like 2.6 better, AFAIK, so I have a good
> incentive to test bits and pieces on 2.6 ;)

(To clarify: I suggested tu run Linux 2.4 only as a test to get more 
clues where the causes might be, not as a permanent solution.)

[...]
>> (I have a PL3507 based enclosure myself but 
>> it worked well so far. Seems I got one with proper firmware.)
> 
> Can you tell me more about what firmware you've got, and what kernel
> versions you've been successful with?

It is a MacPower Prefect II 5.25" enclosure which I use whith a DVD-R/W. 
It's the firmware which originally came with the device. Unfortunately I 
cannot easily extract version information since I don't want to reload 
sbp2 right now (would probably require a reboot). Maybe I give the 
ieee1394diag utility a try next week.

I am running kernel.org's Linux 2.6.11.5 with 1394 drivers at revision 
1284. It works quite well with a few different SBP-2 devices except for 
the usual problems of nodemgr to handle bus resets, the unnerving 
inability of sbp2 and the scsi drivers to manage device removals, and 
rare data transfer problems (but not whith the Prefect II so far) which 
were very problably hardware related.

It's a preemptible uni-processor kernel on an AMD Athlon PC.

> The device is working perfectly
> with MacOSX -- and it seems that the SBP2 driver is part of Darwin. Is
> that useful?

I assume you tried OS X on the same machine. That would mean the 
hardware/ firmware is OK or OS X is able to cope with any hardware/ 
firmware flaws.

> Now... following to your 2nd email...
> 
>>1.) Depending on the firmware of the SBP-2 bridge, the 
>>...
>>Thus you should be able to determine whether you need the parameter or not.
> 
> I saw nothing related to the force inquiry_hack in the logs. I'll
> recheck the source and see if it's consistent with what you're
> describing.

I could check what really happens if a device that needs it is 
confronted with a regular inquiry, but probably not before next weekend.

[...]
> Is it useful if I post the logs for different attempts somewhere?

Probably. Such logs tend do become quite big; at some point it's better 
to put them on a web site instead to post them.

> BTW, I'm not subscribed to the list. CC'ing me would be a great
> courtesy, thanks!

-- 
Stefan Richter
-=====-=-=-= -=-= ===-=
http://arcgraph.de/sr/



