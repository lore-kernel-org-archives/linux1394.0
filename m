Message-ID: <3E2BF28F.92DE4C9F@emt.iis.fhg.de>
From: Joachim Deguara <dga@emt.iis.fhg.de>
MIME-Version: 1.0
Subject: Re: updated versions of satsend/satget
References: <3E2338ED.4070603@keyww.com> <m3n0m42qk1.fsf@lugabout.jhcloos.org> <3E23B1AD.3010906@keyww.com>
Content-Type: multipart/mixed;
 boundary="------------9CDFDF1CC68E063199D01BB0"
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Mon Jan 20 14:41:07 2003
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Travis Griggs <tgriggs@keyww.com>
Cc: linux1394-devel@lists.sourceforge.net

This is a multi-part message in MIME format.
--------------9CDFDF1CC68E063199D01BB0
Content-Type: text/plain; charset=us-ascii
Content-Transfer-Encoding: 7bit

Travis Griggs wrote:
> 
> James H. Cloos Jr. wrote:
> > What version of libraw1394 is this against?
> >
> > It will not compile as is with libraw1394 svn revision 100.
> 
> Any chance you can share what the compilation error is? :)
> 
> And just for grins, I'm curious what the result of 'locate libraw1394.a' is.
> 

No wait, actually he is right here in a way.  Although he had different
problems, i could not get my stuff to compile right either.  AFter a lot
of searching, as i am somewhat new in this realm, i found that after
version 100, iso.c changed in a way that forced the following error

satget.c:126: too few arguments to function `raw1394_iso_recv_start'

It used to wand (handle, start_on_cycle) now it wants
(handle,start_on_cycle,tag_mask,sync).  I included a diff. Its really
nothing.

What is the difference between the rawiso folder and trunk anyway? As I
though that I would need rawiso for this but trunk had all the right
parts, just a newer version of one function.

-joachim

> --
> Travis Griggs
> Key Technology
> One Man's Pink Plane is Another Man's Blue Plane
> 
> -------------------------------------------------------
> This SF.NET email is sponsored by: FREE  SSL Guide from Thawte
> are you planning your Web Server Security? Click here to get a FREE
> Thawte SSL guide and find the answers to all your  SSL security issues.
> http://ads.sourceforge.net/cgi-bin/redirect.pl?thaw0026en
> _______________________________________________
> mailing list linux1394-devel@lists.sourceforge.net
> https://lists.sourceforge.net/lists/listinfo/linux1394-devel

-- 
Joachim Deguara				Email: dga@emt.iis.fhg.de
Fraunhofer IIS-AEMT			Phone: +49 3677/669-4022 
Helmholzring 1, 98693 Ilmenau, Germany	Fax:   +49 3677/669-4024
--------------9CDFDF1CC68E063199D01BB0
Content-Type: text/plain; charset=us-ascii;
 name="satget_working_with_version102.diff"
Content-Transfer-Encoding: 7bit
Content-Disposition: inline;
 filename="satget_working_with_version102.diff"

126c126
< 	if(raw1394_iso_recv_start(handle, -1)) {
---
> 	if(raw1394_iso_recv_start(handle, -1,-1,-1)) {

--------------9CDFDF1CC68E063199D01BB0--




