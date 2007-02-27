Message-ID: <e6babb600702270721x6bde028bl2dcab509115b9d5f@mail.gmail.com>
Date: Tue, 27 Feb 2007 08:21:16 -0700
From: "Robert Crocombe" <rcrocomb@gmail.com>
Subject: Re: ISO/IEC 13213-1994?
In-Reply-To: <45E01747.4090706@s5r6.in-berlin.de>
MIME-Version: 1.0
References: <45D72D67.2090506@s5r6.in-berlin.de>
	<45DAE6FF.3020003@raytheon.com> <45E01747.4090706@s5r6.in-berlin.de>
Content-Type: text/plain; charset=ISO-8859-1; format=flowed
Content-Transfer-Encoding: 7bit
Content-Disposition: inline
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Stefan Richter <stefanr@s5r6.in-berlin.de>
Cc: linux1394-devel@lists.sourceforge.net

On 2/24/07, Stefan Richter <stefanr@s5r6.in-berlin.de> wrote:
> What could that 3 bytes
> long identifier be? Could be something implicit rather than an explicit
> ROM entry. Could be a unique property of a target on a node which
> implements multiple targets, not just multiple logical units.

Hrm.  Well 3 bytes would seem to make it reasonable that it's a
node-immediate value.  Do the SBP specs declare any key IDs in the
range 38-3F which might be interpreted as "this is the Discovery ID"?
Like with the IIDC (video) spec, the unit directory has the 1394 Trade
Association as the specifier ID (0x00A02D), so that key IDs in the
unit dependent directory in the range 38-3F mean whatever they say
they do.  For IIDC it's:

38 "unit_sub_sw_version"
39-3B reserved
3C vendor_unique_info_0
3D vendor_unique_info_1
3E vendor_unique_info_2
3F vendor_unique_info_3

not very imaginative.

Oh, and since our Xerox machines do OCR when they scan documents, I
printed out the spec and scanned it back in (evil me).  No occurances
of "discovery" at all: "disco" yielded only matches on "disconnected".

-- 
Robert Crocombe



