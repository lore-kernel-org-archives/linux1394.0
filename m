Message-ID: <4796D305.4000405@redhat.com>
Date: Wed, 23 Jan 2008 00:39:17 -0500
From: Jarod Wilson <jwilson@redhat.com>
MIME-Version: 1.0
Subject: Re: giving up on config rom issues
References: <tkrat.1252198906dd70f1@s5r6.in-berlin.de>	<4792DF1E.1030305@redhat.com>	<47932E89.1010804@s5r6.in-berlin.de>
	<47938A35.2060905@redhat.com> <4796526F.409@redhat.com>
In-Reply-To: <4796526F.409@redhat.com>
Content-Type: text/plain; charset=ISO-8859-1
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: linux1394-devel@lists.sourceforge.net

Jarod Wilson wrote:
> Jarod Wilson wrote:
>> Stefan Richter wrote:
>>> Jarod Wilson wrote:
>> [...]
>>>> Makes me wonder if the "giving up on config rom" problem might actually turn
>>>> out to be another case where we just need to wait longer (still haven't got
>>>> around to looking at that code just yet).
>>> So far the timings and retry strategy looked fine to me, but it's better
>>> to have more eyes looking at that.  Maybe there are also issues with bus
>>> reset while reading the ROM.  However, go look at it with an open mind.
>>> And a little bit of debug logging should clue us in.
>> Definitely going in with an open mind, since pretty much all the code is still
>> new to me. :)
>>
>> So far, I've traced the failure down to the first read_rom call for index 0 in
>> read_bus_info_block (in fw-device.c). Tracing further isn't as simple, still
>> need to figure what all is going on in fw_send_request() and
>> fw_fill_request(), but probably won't get to that until tomorrow (family
>> duties beckon :).
> 
> Okay, I'm on to something... I still need to clean up all the debug crap I've
> added and isolate exactly what it is that made things work, but I've got
> multiple drives all working with my laptop controller, which previously did
> nothing but give up on config roms for every drive I'd tried. Will hopefully
> have a viable patch shortly... :)

Nope, not yet. Best as I can tell, there's a subtle race condition that I
haven't yet isolated.

The times I can't access the drive, I'm getting a bus reset before
successfully reading the config rom, and all subsequent attempts fail to read
the config rom fail as well.

When I do manage to read the config rom, there's a bus reset not long after
'created new fw device fw1...'. Following that reset, I can login to the drive
and everything behaves normally. Out of hours tonight, will prod more
tomorrow, almost there...

-- 
Jarod Wilson
jwilson@redhat.com




