Content-class: urn:content-classes:message
MIME-Version: 1.0
Subject: RE: ISO/IEC 13213-1994?
Date: Tue, 27 Feb 2007 16:18:35 -0000
Message-ID: <BB29C48515F7A84FA1892C01BA31392701781801@muttley.corp.oxsemi.com>
From: "Duncan Beadnell" <duncan.beadnell@oxsemi.com>
Content-Type: text/plain; charset="us-ascii"
Content-Transfer-Encoding: quoted-printable
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Robert Crocombe <rcrocomb@gmail.com>, Stefan Richter <stefanr@s5r6.in-berlin.de>
Cc: linux1394-devel@lists.sourceforge.net



Directory_ID entry is section 7.7.19 of IEEE1212-2001.

Optional config rom entry - key 0x20.

It uniquely identifies a unit directory that can change location in the
config rom.  It goes on to define how implicit Directory_IDs for a unit
directory that doesn't contain a 0x20 key are determined and that
implicit and explicit IDs are 24 bits long and shall be unique.

Implicit ID is the bottom 24 bits of the offset of the start of the
directory from address 0x000000000000 rather than a count of unit
directories in the config rom.=20


So I guess it can be used as a tag for specific functionality and so
seems to make sense in the context of UD_ID in
"${EUI_64}:${UD_ID}:${LUN}".


Duncan



> -----Original Message-----
> From: linux1394-devel-bounces@lists.sourceforge.net=20
> [mailto:linux1394-devel-bounces@lists.sourceforge.net] On=20
> Behalf Of Robert Crocombe
> Sent: 27 February 2007 15:21
> To: Stefan Richter
> Cc: linux1394-devel@lists.sourceforge.net
> Subject: Re: ISO/IEC 13213-1994?
>=20
> On 2/24/07, Stefan Richter <stefanr@s5r6.in-berlin.de> wrote:
> > What could that 3 bytes
> > long identifier be? Could be something implicit rather than=20
> an explicit
> > ROM entry. Could be a unique property of a target on a node which
> > implements multiple targets, not just multiple logical units.
>=20
> Hrm.  Well 3 bytes would seem to make it reasonable that it's a
> node-immediate value.  Do the SBP specs declare any key IDs in the
> range 38-3F which might be interpreted as "this is the Discovery ID"?
> Like with the IIDC (video) spec, the unit directory has the 1394 Trade
> Association as the specifier ID (0x00A02D), so that key IDs in the
> unit dependent directory in the range 38-3F mean whatever they say
> they do.  For IIDC it's:
>=20
> 38 "unit_sub_sw_version"
> 39-3B reserved
> 3C vendor_unique_info_0
> 3D vendor_unique_info_1
> 3E vendor_unique_info_2
> 3F vendor_unique_info_3
>=20
> not very imaginative.
>=20
> Oh, and since our Xerox machines do OCR when they scan documents, I
> printed out the spec and scanned it back in (evil me).  No occurances
> of "discovery" at all: "disco" yielded only matches on "disconnected".
>=20
> --=20
> Robert Crocombe
>=20
> --------------------------------------------------------------
> -----------
> Take Surveys. Earn Cash. Influence the Future of IT
> Join SourceForge.net's Techsay panel and you'll get the=20
> chance to share your
> opinions on IT & business topics through brief surveys-and earn cash
> http://www.techsay.com/default.php?page=3Djoin.php&p=3Dsourceforge
> &CID=3DDEVDEV
> _______________________________________________
> mailing list linux1394-devel@lists.sourceforge.net
> https://lists.sourceforge.net/lists/listinfo/linux1394-devel
>=20




