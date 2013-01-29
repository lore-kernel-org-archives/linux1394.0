Message-ID: <1359468630.4474.160.camel@thor.lan>
Subject: Re: [PATCH] staging/fwserial: Fix endian issue in unit directory.
From: Peter Hurley <peter@hurleysoftware.com>
Date: Tue, 29 Jan 2013 09:10:30 -0500
In-Reply-To: <20130129090817.188c85d5@stein>
References: <510744CA.5030109@linux-ipv6.org> <20130129090817.188c85d5@stein>
Mime-Version: 1.0
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Stefan Richter <stefanr@s5r6.in-berlin.de>
Cc: YOSHIFUJI Hideaki <yoshfuji@linux-ipv6.org>, Greg Kroah-Hartmann <gregkh@linuxfoundation.org>, linux1394-devel@lists.sourceforge.net

[cc'ing Greg Kroah-Hartmann]

On Tue, 2013-01-29 at 09:08 +0100, Stefan Richter wrote:
> On Jan 29 YOSHIFUJI Hideaki wrote:
> > Signed-off-by: YOSHIFUJI Hideaki <yoshfuji@linux-ipv6.org>
> > ---
> >  drivers/staging/fwserial/fwserial.c |   10 ++++++++++
> >  1 file changed, 10 insertions(+)
> > 
> > diff --git a/drivers/staging/fwserial/fwserial.c b/drivers/staging/fwserial/fwserial.c
> > index d03a7f5..0234d76 100644
> > --- a/drivers/staging/fwserial/fwserial.c
> > +++ b/drivers/staging/fwserial/fwserial.c
> > @@ -2513,14 +2513,24 @@ static struct fw_driver fwserial_driver = {
> >  #define FW_ROM_DESCRIPTOR(ofs)	(((CSR_LEAF | CSR_DESCRIPTOR) << 24) | (ofs))
> >  
> >  struct fwserial_unit_directory_data {
> > +#ifdef __LITTLE_ENDIAN
> >  	u16	crc;
> >  	u16	len;
> > +#else
> > +	u16	len;
> > +	u16	crc;
> > +#endif
> >  	u32	unit_specifier;
> >  	u32	unit_sw_version;
> >  	u32	unit_addr_offset;
> >  	u32	desc1_ofs;
> > +#ifdef __LITTLE_ENDIAN
> >  	u16	desc1_crc;
> >  	u16	desc1_len;
> > +#else
> > +	u16	desc1_len;
> > +	u16	desc1_crc;
> > +#endif
> >  	u32	desc1_data[5];
> >  } __packed;
> >  
> 
> Nope, this should have been an array of u32 from the beginning.  There is
> no need to start messing around with #ifdef here.

Ok. How about this?

--- >% ---
Subject: [PATCH] staging/fwserial: Fix endian issue in unit directory


Reported-by: YOSHIFUJI Hideaki <yoshfuji@linux-ipv6.org>
Signed-off-by: Peter Hurley <peter@hurleysoftware.com>
---
 drivers/staging/fwserial/fwserial.c | 11 +++++------
 1 file changed, 5 insertions(+), 6 deletions(-)

diff --git a/drivers/staging/fwserial/fwserial.c b/drivers/staging/fwserial/fwserial.c
index 8983911..5d22b6c 100644
--- a/drivers/staging/fwserial/fwserial.c
+++ b/drivers/staging/fwserial/fwserial.c
@@ -2546,26 +2546,25 @@ static struct fw_driver fwserial_driver = {
 /* XXX: config ROM definitons could be improved with semi-automated offset
  * and length calculation
  */
+#define FW_ROM_LEN(quads)	((quads) << 16)
 #define FW_ROM_DESCRIPTOR(ofs)	(((CSR_LEAF | CSR_DESCRIPTOR) << 24) | (ofs))
 
 struct fwserial_unit_directory_data {
-	u16	crc;
-	u16	len;
+	u32	len_crc;
 	u32	unit_specifier;
 	u32	unit_sw_version;
 	u32	unit_addr_offset;
 	u32	desc1_ofs;
-	u16	desc1_crc;
-	u16	desc1_len;
+	u32	desc1_len_crc;
 	u32	desc1_data[5];
 } __packed;
 
 static struct fwserial_unit_directory_data fwserial_unit_directory_data = {
-	.len = 4,
+	.len_crc = FW_ROM_LEN(4),
 	.unit_specifier = FW_UNIT_SPECIFIER(LINUX_VENDOR_ID),
 	.unit_sw_version = FW_UNIT_VERSION(FWSERIAL_VERSION),
 	.desc1_ofs = FW_ROM_DESCRIPTOR(1),
-	.desc1_len = 5,
+	.desc1_len_crc = FW_ROM_LEN(5),
 	.desc1_data = {
 		0x00000000,			/*   type = text            */
 		0x00000000,			/*   enc = ASCII, lang EN   */
-- 
1.8.1.1






