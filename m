Subject: Re: MacAlly external HD enclosure not working
References: <4D3D01EC-F625-11D8-95B1-00039303BE58@s5r6.in-berlin.de>
From: Ian Soboroff <ian.soboroff@nist.gov>
In-Reply-To: <4D3D01EC-F625-11D8-95B1-00039303BE58@s5r6.in-berlin.de> (Stefan
	Richter's message of "Wed, 25 Aug 2004 01:28:27 +0200")
Message-ID: <9cf7jrn75ga.fsf@rogue.ncsl.nist.gov>
MIME-Version: 1.0
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Wed Aug 25 05:45:06 2004
Content-Type: text/plain; charset=us-ascii
Content-Transfer-Encoding: 8bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Stefan Richter <stefanr@s5r6.in-berlin.de>
Cc: linux1394-devel@lists.sourceforge.net

Stefan Richter <stefanr@s5r6.in-berlin.de> writes:

>> CSR ROM Info
>> ------------
>> GUID: 0x0000000000000000
>> Node Capabilities: 0x00000000
>> Vendor ID: 0x00000000
>> Unit Spec ID: 0x00000000
>> Unit SW Version: 0x00000000
>> Model ID: 0x00000000
>> Nr. Textual Leafes: 0
>>
>> Vendor: (null)
>> Textual Leafes:
>
> Alas, both gscanbus and the ieee1394 driver's nodemgr did
> not succeed to read the ROM. (According to the log in your
> previous mail, the nodemgr attempted to read it indeed but
> failed with an unspecific message about a parse error.) The
> nodemgr needs the ROM to decide which protocol driver to
> bind to a unit, e.g. sbp2 if unit spec id = 0x609e and unit
> sw version = 0x10483.
>
> If I understand correctly how gscanbus works, it has an own
> little routine to fetch and interpret the ROM. This indicates
> that the HD enclosure really did not construct a (valid)
> config ROM.

Is there a way to use the raw1394 device to just dump the ROM space?
We could see if either the ROM is bad, or just screwy such that the
interpreters choke on it.

Ian




