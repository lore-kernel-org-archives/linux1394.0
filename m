Message-ID: <3FE71459.1030301@bitplanet.net>
From: =?ISO-8859-1?Q?Kristian_H=F8gsberg?= <krh@bitplanet.net>
MIME-Version: 1.0
Subject: Re: Estimating bus load
References: <1071937252.8249.8.camel@spiff> <3FE62A20.3080000@bitplanet.net> <1072086835.376.38.camel@spiff>
In-Reply-To: <1072086835.376.38.camel@spiff>
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Mon Dec 22 07:58:04 2003
Content-Type: text/plain; charset=ISO-8859-1; format=flowed
Content-Transfer-Encoding: 8bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Damien Douxchamps <d.douxchamps@tele.ucl.ac.be>
Cc: linux 1394 development list <linux1394-devel@lists.sourceforge.net>, libdc1394-devel <libdc1394-devel@lists.sourceforge.net>

Damien Douxchamps wrote:
> Hi Kristian,
> 
> On Mon, 2003-12-22 at 00:17, Kristian Høgsberg wrote:
> 
>>Damien Douxchamps wrote:
>>
>>>Hi all,
>>>
>>>I'd like to estimate the load of a set of 1394 cameras on the bus in
>>>order to warn users when saturation is near. Does someone know how to do
>>>this? Or maybe briefly tell me what are the constrains governing the bus
>>>load? I'm a bit confused about how to relate packets, cycles, devices,
>>>bandwidth,...
>>
>>You could just read out the contents of the BANDWIDTH_AVAILABLE 
>>register.  It is offset 0xfffff0000220 at the IRM node.  The contents of 
>>this register gives the amount of remaining bandwidth on the bus, 
>>measured in bandwith units.  A bandwidth unit is the time it takes to 
>>send a quadlet at S1600 - for example, sending 11 quadlets at S400 
>>requires 11 * 4 bandwidth units.  Of course, this only works if the 
>>applications that initiate isochronous streams allocate bandwidth as 
>>required.
> 
> Interesting way to do it, but the IRM keeps its 0x1333 (4915) value at
> all times...?

The BANDWIDTH_AVAILABLE register isn't updated automatically; it is a
requirement that applications allocate necessary bandwidth prior to
initiating isochronous traffic.  This is done by performing a
compare-swap lock transaction against the IRM: 1) read out the contents
of the BANDWIDTH_AVAILABLE register, 2) compute new value for the
register by subtracting desired amount of bandwidth, 3) send
compare-swap lock transaction to IRM to update value, 4) verify that the
transcation succeeded and that the returned old value equals the value
originally read from the IRM.  If all this succeeds, you have set aside
the required bandwith and can start streaming (provided you have
allocated an isochronous channel).  When you have finished streaming you
deallocate the bandwith in the same way.

When all streaming applications obey this protocol, the
BANDWIDTH_AVAILABLE will reflect the remaining bandwidth on the bus at
any time.

>>Initially 4915 bandwith units are available: 1600 Mbit/s gives 6144 
>>quadlets/cycle (1600 Mbit/s * 125 us/cycle = 6144 quadlets/cycle), but 
>>only 80% of those can be reserved for isochronous traffic, 80% of 6144 = 
>>4915.
> 
> That info is interesting. Someone wrote in libdc that it was possible to
> calculate the camera framerate when using Format_7. Without going into
> the details, it means it is possible to get the framerate (and thus the
> busload) with only this information:
> 
> - the packet size (example: 3440 bytes)
> - the image size  (example: 2755440 bytes)
> - the bus speed (400Mb/s)
> - the '4915' units limit.

The only things that matter for calculating the bus load is the maximum
possible isochronous packet size and the transmission speed.  I'm not
familiar with Format_7, but if the packet payload is 3440 bytes then the
packet size is 430 quadlets + 3 quadlets (isochronous header + 2 CRC32s)
= 433 quadlets. At S400, that amounts to 4 * 433 = 1732 bandwidth units,
which you must allocate from the IRM using the mechanism described above.

Kristian




