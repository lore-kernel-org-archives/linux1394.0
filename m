Subject: RE: image capture and hubs
From: Steve Kinneberg <kinnebergsteve@acmsystems.com>
In-Reply-To: <LCEIIHMNDMMNBIKJGOEKIEIIDMAA.matt.pujol@lsil.com>
References: <LCEIIHMNDMMNBIKJGOEKIEIIDMAA.matt.pujol@lsil.com>
Message-Id: <1056039562.6045.7079.camel@stevek>
Mime-Version: 1.0
Content-Type: multipart/mixed; boundary="=-hQn3VLW2pxNhsqIICIq4"
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Thu Jun 19 09:20:12 2003
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Matt Pujol <mattp@lsil.com>
Cc: Steve Kinneberg <kberg@pobox.com>, Bill Fink <billfink@mindspring.com>, Daniel.A.Christian@NASA.gov, Linux1394 Devel <linux1394-devel@lists.sourceforge.net>

--=-hQn3VLW2pxNhsqIICIq4
Content-Type: text/plain
Content-Transfer-Encoding: 7bit

On Thu, 2003-06-19 at 08:42, Matt Pujol wrote:
> Hi Steve,
> 
> I wasn't sure if the attempt-root parameter was still available, so I
> figured I'd suggest it and see what happened.
> 
> The cylemaster selection/IRM/Bus manager algorithms has been one of my
> ritual concerns with the Linux 1394 stack.  It seems that in this case it's
> broken.  One of the basic issues with the driver stack is that the Bus

I'm wondering if the PHY config packet that gets generated has an endian
issue.  They're not created in the same way as normal packets.

I'm wondering if anyone who is experiencing these problems could try
this quick patch.  I don't know if it will really fix anything, but a
quick look at the code makes me think that one type of machine (big
endian or little endian) is sending the PHY packet out byteswapped.



-- 
Steve Kinneberg
ACM Systems
3034 Gold Canal Drive
Rancho Cordova, CA  95670
Phone: (916) 463-7987
Email: kinnebergsteve at acmsystems dot com

--=-hQn3VLW2pxNhsqIICIq4
Content-Disposition: attachment; filename=phy_test.patch
Content-Type: text/x-patch; name=phy_test.patch; charset=ISO-8859-1
Content-Transfer-Encoding: base64

SW5kZXg6IGllZWUxMzk0X2NvcmUuYw0KPT09PT09PT09PT09PT09PT09PT09PT09PT09PT09PT09
PT09PT09PT09PT09PT09PT09PT09PT09PT09PT09PT09PQ0KLS0tIGllZWUxMzk0X2NvcmUuYwko
cmV2aXNpb24gOTYxKQ0KKysrIGllZWUxMzk0X2NvcmUuYwkod29ya2luZyBjb3B5KQ0KQEAgLTQ3
NCw5ICs0NzQsOSBAQA0KIAlwYWNrZXQtPnR5cGUgPSBocHNiX3JhdzsNCiAJcGFja2V0LT5oZWFk
ZXJbMF0gPSAwOw0KIAlpZiAocm9vdGlkICE9IC0xKQ0KLQkJcGFja2V0LT5oZWFkZXJbMF0gfD0g
cm9vdGlkIDw8IDI0IHwgMSA8PCAyMzsNCisJCXBhY2tldC0+aGVhZGVyWzBdIHw9IGNwdV90b19i
ZTMyKHJvb3RpZCA8PCAyNCB8IDEgPDwgMjMpOw0KIAlpZiAoZ2FwY250ICE9IC0xKQ0KLQkJcGFj
a2V0LT5oZWFkZXJbMF0gfD0gZ2FwY250IDw8IDE2IHwgMSA8PCAyMjsNCisJCXBhY2tldC0+aGVh
ZGVyWzBdIHw9IGNwdV90b19iZTMyKGdhcGNudCA8PCAxNiB8IDEgPDwgMjIpOw0KIA0KIAlwYWNr
ZXQtPmhlYWRlclsxXSA9IH5wYWNrZXQtPmhlYWRlclswXTsNCiANCg==

--=-hQn3VLW2pxNhsqIICIq4--




