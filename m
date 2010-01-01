Message-ID: <4B3DF8A8.4020103@s5r6.in-berlin.de>
Date: Fri, 01 Jan 2010 14:29:12 +0100
From: Stefan Richter <stefanr@s5r6.in-berlin.de>
MIME-Version: 1.0
Subject: User report of what could be an encounter of TI PHY erratum SLLZ012
References: <bug-492718-194327@bugzilla.redhat.com>
	<201001010213.o012Du9c011602@bzweb02.app.bz.hst.phx2.redhat.com>
In-Reply-To: <201001010213.o012Du9c011602@bzweb02.app.bz.hst.phx2.redhat.com>
Content-Type: text/plain; charset=ISO-8859-1
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: linux1394-devel@lists.sourceforge.net

For the list to know.  Original topic of the respective bugzilla entry
is "[firewire_core] giving up on config rom for node if fcc0 after
connect of external disk drive" but that was different from what is
discussed in the following comments.

bugzilla@redhat.com wrote:
>> Please do not reply directly to this email. All additional
>> comments should be made in the comments box of this bug.
>> 
>> https://bugzilla.redhat.com/show_bug.cgi?id=492718
>> 
>> 
>> --- Comment #5 from tom10256@hotmail.com  2009-12-31 21:13:52 EDT ---
>> Created an attachment (id=381136)
>>  --> (https://bugzilla.redhat.com/attachment.cgi?id=381136)
>> A further dmesg exhibiting the same or related problem
>> 
>> I have encountered the same or similar bug. My setup is as follows: Intel
>> DP55WB motherboard with an integrated firewire 400 port. Attached to it is a
>> Formac Disk 500 XTR. The Formac is a dual-IDE (master/slave) enclosure
>> containing two 250GB drives which it presents to the Firewire bus as a single
>> 500GB disk. It uses an Oxford 912 bridge chip.
>> 
>> The bug occurred after I wrote 226GB to the drives (which show a formatted
>> capacity of 459GB), i.e. possibly once writes to the second disk in the set
>> commenced. The Firewire port then become non-functional (I was unable to attach
>> and have recognized any Firewire device), until I executed "modprobe -r
>> firewire-ohci" and then "modprobe firewire-ohci", following which the Firewire
>> port became fully functional again.
>> 
>> The Formac is well powered, and has been working without a hitch for an
>> extended period of time with a Mac. Just prior to attaching it to my Linux
>> server, I took the drives out and tested them internally. I ran "badblocks -w"
>> as well as "smartctl -t offline" and both disks were given a stellar report by
>> smartmontools.
>> 
>> I attach the output of dmesg (which includes the output after I ran modprobe
>> and attached another 1TB external Firewire disk).
>> 
> 
> 
> 
> 
> --- Comment #6 from Stefan Richter <stefan-r-rhbz@s5r6.in-berlin.de>  2010-01-01 08:18:32 EDT ---
> Re comment 0 and comment 4:
> Niels, did you have a chance to collect the requested information?
> 
> Re comment 5:
> Tom10256, yours is a different issue.  The config ROM of Niels' disk cannot be
> read or parsed already from the outset.  But in your case, this succeeded
> initially, but after a good amount of successful I/O, the bus fell into a loop
> (or longer series) of bus reset events and some self-identification complete
> events, yet normal I/O was not possible anymore.  Why the bus reset series
> happened is not clear, but the subsequent inaccessibility of any FireWire
> device until module reloading can be explained.
> 
> The OXFW912 in your disk generally works very reliably.  I have two different
> enclosures with this bridge myself (a MacPower and a VulcanTech), each filled
> to the brim, and on occasions I wrote their whole contents in one go.  The only
> known issue that OXFW912 based devices may have is an erratum of an older Texas
> Instruments FireWire 800 PHY chip (PHY = physical bus interface) --- TSB81BA3
> until revision C inclusive --- but that erratum is only relevant on pure
> FireWire 800 buses, not FireWire 400.
> 
> According to a web search, Intel DP55WB's onboard FireWire controller is a
> Texas Instruments TSB43AB22 or TSB43AB22A.  This chip's PHY on the other hand
> is apparently affected by another erratum,
> http://focus.ti.com/lit/er/sllz012/sllz012.pdf, which explains the bus becoming
> non-functional.
> 
> One *possible* cause for unwanted bus reset storms during I/O is poor layout of
> circuit boards in a device or PC.  Especially FireWire controllers on
> motherboards are often rather distant from the FireWire port, therefore a part
> of the interconnect might be slightly off the electrical specification.  Surely
> there are hardware engineers out there who think they could lay out FireWire
> 400 connections as sloppily as they are used to with USB 2.0 (480 Mb/s)
> connections.  According to Intel's board manual, the layout is the typical
> underwhelming one found on many FireWire equipped boards:  There is a two-port
> FireWire controller, one of its ports is made available as a standard 6-pin
> port somewhere at the middle of the back edge of the board, while the other
> port ends in a pin header somewhere at the left/bottom edge of the board, i.e.
> fairly distantly from each other.  Worse, if a jumper cable is connected to
> this pin header and a front panel connector, you have another weak link on the
> bus.
> 
> Now, what can our drivers do to mitigate such problems?  We already worked on
> making the firewire-sbp2 driver (storage protocol driver) robust against
> temporary disturbance of the bus.  What appears to be missing for a setup like
> yours is a workaround for erratum SLLZ012.  I have logged this as an RFE at
> http://ieee1394.wiki.kernel.org/index.php/To_Do#firewire-ohci.
> 
> If you feel that this needs to be tracked in bugzilla, please open a new bug
> for  it either here or at bugzilla.kernel.org.  Let's keep /this/ bug entry
> limited to Niels' particular issue.
> 


-- 
Stefan Richter
-=====-==-=- ---= ----=
http://arcgraph.de/sr/



