Subject: Small patch to remove erroneous setting of busmgr_id
From: Steve Kinneberg <kinnebergsteve@acmsystems.com>
Message-Id: <1037667800.5306.251.camel@stevek>
Mime-Version: 1.0
Content-Type: multipart/mixed; boundary="=-4W/wa2liNSIffn2epCaL"
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Mon Nov 18 17:05:06 2002
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Linux1394dev <linux1394-devel@lists.sourceforge.net>

--=-4W/wa2liNSIffn2epCaL
Content-Type: text/plain
Content-Transfer-Encoding: 7bit

It has been mentioned before on this list that the Linux 1394 stack is
not yet bus manager capable but does set an internal flag that it is the
bus manager.  This small patch removes the setting of this flag. 
Setting of the busmgr_id variable should be done when there is code that
does actual bus management (which is already in the TODO file).

If this patch causes problems that I'm not aware of, I'd be interested
in knowing what they are.

Thanks,
-- 
Steve Kinneberg
ACM Systems
3034 Gold Canal Drive
Rancho Cordova, CA  95670
Phone: (916) 463-7987
Email: kinnebergsteve@acmsystems.com

--=-4W/wa2liNSIffn2epCaL
Content-Disposition: attachment; filename=ieee1394_core.patch
Content-Type: text/x-patch; name=ieee1394_core.patch; charset=ISO-8859-1
Content-Transfer-Encoding: quoted-printable

--- trunk-693/ieee1394=5Fcore.c	Sat Nov 16 12:33:37 2002
+++ ieee1394/ieee1394=5Fcore.c	Mon Nov 18 16:34:36 2002
@@ -396,9 +396,6 @@
         /* irm=5Fid is kept up to date by check=5Fselfids() */
         if (host->irm=5Fid =3D=3D host->node=5Fid) {
                 host->is=5Firm =3D 1;
-                host->is=5Fbusmgr =3D 1;
-                host->busmgr=5Fid =3D host->node=5Fid;
-                host->csr.bus=5Fmanager=5Fid =3D host->node=5Fid;
         } else {
                 host->is=5Fbusmgr =3D 0;
                 host->is=5Firm =3D 0;

--=-4W/wa2liNSIffn2epCaL--




