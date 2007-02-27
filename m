Message-ID: <45E4869A.3030406@s5r6.in-berlin.de>
Date: Tue, 27 Feb 2007 20:29:30 +0100
From: Stefan Richter <stefanr@s5r6.in-berlin.de>
MIME-Version: 1.0
Subject: Re: ISO/IEC 13213-1994?
References: <BB29C48515F7A84FA1892C01BA31392701781801@muttley.corp.oxsemi.com>
In-Reply-To: <BB29C48515F7A84FA1892C01BA31392701781801@muttley.corp.oxsemi.com>
Content-Type: text/plain; charset=ISO-8859-1
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Duncan Beadnell <duncan.beadnell@oxsemi.com>
Cc: linux1394-devel@lists.sourceforge.net

Duncan Beadnell wrote:
> Directory_ID entry is section 7.7.19 of IEEE1212-2001.
> 
> Optional config rom entry - key 0x20.
> 
> It uniquely identifies a unit directory that can change location in the
> config rom.

That would make a lot of sense as a part of SCSI/SBP target identifiers.
The mismatch of Directory ID vs. Discovery ID and 1212-2001 vs.
1212-1994 is still strange though. Maybe the editors of SAM had a lot of
fun playing Chinese wispers back in these old days.

> It goes on to define how implicit Directory_IDs for a unit
> directory that doesn't contain a 0x20 key are determined and that
> implicit and explicit IDs are 24 bits long and shall be unique.
> 
> Implicit ID is the bottom 24 bits of the offset of the start of the
> directory from address 0x000000000000 rather than a count of unit
> directories in the config rom. 
> 
> 
> So I guess it can be used as a tag for specific functionality and so
> seems to make sense in the context of UD_ID in
> "${EUI_64}:${UD_ID}:${LUN}".

Fortunately, coming and going of unit directories on nodes with several
unit directories is not a really relevant problem in practice.
Nevertheless it wouldn't hurt to /a/ let sbp2 export the Directory_ID
instead of nodemgr's ud ID (as an option, so that we don't break
people's existing device mappings) and /b/ implement something in
nodemgr to try to track unit directories after ROM generation changes.
Nodemgr currently destroys all units ( = disconnects them from drivers)
and creates new ones if a node updated its ROM generation.
-- 
Stefan Richter
-=====-=-=== --=- ==-==
http://arcgraph.de/sr/



