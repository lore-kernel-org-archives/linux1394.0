Message-ID: <44F317F2.9070609@s5r6.in-berlin.de>
Date: Mon, 28 Aug 2006 18:21:06 +0200
From: Stefan Richter <stefanr@s5r6.in-berlin.de>
MIME-Version: 1.0
Subject: Re: firewire issues w/ 2.6...
References: <44DB271B.1020000@lewis.ch>	<44DB6C97.5090602@s5r6.in-berlin.de>	<44E487CE.5080301@lewis.ch>	<44E4C2DB.6090505@s5r6.in-berlin.de>	<44E5BB39.1010008@lewis.ch>	<44E6F0C9.7070100@s5r6.in-berlin.de>
	<44E71974.8090407@lewis.ch> <44E72D48.3090606@s5r6.in-berlin.de>
	<44F307BC.4080800@lewis.ch>
In-Reply-To: <44F307BC.4080800@lewis.ch>
Content-Type: text/plain; charset=ISO-8859-1; format=flowed
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: michael@lewis.ch
Cc: linux1394-devel@lists.sourceforge.net

Michael W. Lewis wrote:
> How would I identify "electrical problems" on the bus if
> there is no logging information which might lead one to
> such a conclusion?
> 
> I have two discs (a Samsung and a Maxtor), each in their
> own enclosure. I have a Genesys IDE/PCI host board.
> Sometimes, I have them daisy chained, sometimes each in
> its own "hole" in the Host board.
> 
> I have now run "all combinations" of cables, enclosures,
> devices and power sequences.

The kind of problems I referred to (EMI or out-of-spec hardware 
components) cannot be detected by software. The problems that you 
described strongly hint towards such problems. If reconnect or relogin 
messages (or messages of failed relogin) appear even though nothing was 
plugged in or out shortly before the message, then the hardware is faulty.

If this happens with any of the two disks and any of the cables you 
have, one likely culprit is of course the controller board. If it is 
still under warranty, get a replacement from the dealer. (Ideally get a 
different type of cards to rule out problems of the whole series.) 
Still, there may be other factors besides the card.

> - Is there any reason to believe that Maxtor disks (L200P0)
>   present a particular problem when attached via Firewire
>   enclosures???

It is very unlikely that a particular HDD influences the FireWire bus. 
After all, it sits behind the FireWire-to-IDE bus bridge.

What may happen is that a particularly hot running HDD may contribute to 
FireWire interface chips to overheat in non-ventilated enclosures. This 
could essentialy lead to electrical problems too. I don't know if the 
L200P0 produces much heat. Since you say you tried different 
combinations, I think this is not an issue here.

> - Has anyone any experience with using TWO Firewire devices
>   at the same time? (To eliminate problems with critical
>   section / resource locking problems.)

I am often using two SBP-2 devices together, sometimes even more than 
two. Works well for me. Reconnect or relogin when something was plugged 
in or out basically always succeeds. Reconnect or relogin during ongoing 
I/O mostly works, there are only sometimes I/O errors when I do that. 
(Therefore I avoid plugin/ plugout while there is I/O on the same bus. 
But I intend to improve the driver for this situation.)

Problems like you mentioned, particularly reconnect or relogin attempts 
when I did not plug something in or out, occurred here
  - when I used a front panel connector where I had an adjacent sound
    port plugged in incorrectly into the motherboard,
  - when I used a very long 1394a/ FireWire 400 cable,
  - when I used a very long 1394b/ FireWire 800 cable.
These cables were not longer than the spec allows (about 4.5m) but I 
suspect the controller and/or disks did not produce clean enough signals 
for such a setup. These sporadic relogins sometimes failed and thus 
ended up with offlined SCSI devices.
-- 
Stefan Richter
-=====-=-==- =--- ===--
http://arcgraph.de/sr/



