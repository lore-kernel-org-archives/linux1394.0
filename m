Message-ID: <45F32260.7010803@s5r6.in-berlin.de>
Date: Sat, 10 Mar 2007 22:25:52 +0100
From: Stefan Richter <stefanr@s5r6.in-berlin.de>
MIME-Version: 1.0
Subject: Re: ISO/IEC 13213-1994?
References: <45D72D67.2090506@s5r6.in-berlin.de>	
	<45DAE6FF.3020003@raytheon.com>
	<45E01747.4090706@s5r6.in-berlin.de>
	<e6babb600702270721x6bde028bl2dcab509115b9d5f@mail.gmail.com>
In-Reply-To: <e6babb600702270721x6bde028bl2dcab509115b9d5f@mail.gmail.com>
Content-Type: text/plain; charset=ISO-8859-1
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Robert Crocombe <rcrocomb@gmail.com>
Cc: linux1394-devel@lists.sourceforge.net

Robert Crocombe wrote on 2007-02-27:
> On 2/24/07, Stefan Richter <stefanr@s5r6.in-berlin.de> wrote:
>> What could that 3 bytes long identifier be?
...
> Do the SBP specs declare any key IDs in the
> range 38-3F which might be interpreted as "this is the Discovery ID"?
> Like with the IIDC (video) spec, the unit directory has the 1394 Trade
> Association as the specifier ID (0x00A02D), so that key IDs in the
> unit dependent directory in the range 38-3F mean whatever they say
> they do.  For IIDC it's:
> 
> 38 "unit_sub_sw_version"
> 39-3B reserved
> 3C vendor_unique_info_0
> 3D vendor_unique_info_1
> 3E vendor_unique_info_2
> 3F vendor_unique_info_3
> 
> not very imaginative.

Just to wrap this up: The SBP-2|3 specs have some of such key IDs but
not a Discovery ID either.

Specifier ID is 0x00609e (Accredited Standards Committee X3/ INCITS),
immediate entries with keys between 38-3f are
38) command_set_spec_id
39) command_set
3a) unit_characteristics (mgt_orb_timeout, orb_size)
3b) command_set_revision
3c) firmware_revision
3d) reconnect_timeout
3e) fast_start (in SBP-3 only)

That pretty much leaves the Directory ID, which Duncan spotted in IEEE
1212, as a candidate for what the SAM editors had in mind.
-- 
Stefan Richter
-=====-=-=== --== -=-=-
http://arcgraph.de/sr/



